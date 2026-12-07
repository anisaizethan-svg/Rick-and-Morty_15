import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import '../data/models/character.dart';
import '../data/repositories/character_repo.dart';

part 'character_event.dart';
part 'character_state.dart';
part 'character_bloc.freezed.dart';

class CharacterBloc extends HydratedBloc<CharacterEvent, CharacterState> {
  CharacterBloc(this._repo, {super.storage})
    : super(const CharacterState.initial()) {
    on<CharacterEvent>(_onEvent);
    final restored = state;
    if (restored is CharacterInitial) {
      add(CharacterEvent.fetch(name: restored.query));
    }
  }

  final CharacterRepo _repo;
  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  String get storagePrefix => 'character_bloc';

  Future<void> _onEvent(
    CharacterEvent event,
    Emitter<CharacterState> emit,
  ) async {
    switch (event) {
      case _SearchChanged(:final name):
        final query = name.trim();
        if (query == state.query) return;
        _searchDebounce?.cancel();
        final requestId = ++_requestId;
        emit(CharacterState.loading(query: query));
        _searchDebounce = Timer(const Duration(milliseconds: 400), () {
          add(CharacterEvent.debouncedSearch(query, requestId));
        });
      case _DebouncedSearch(:final name, :final requestId):
        if (requestId != _requestId) return;
        _searchDebounce = null;
        await _fetchFirst(name, emit);
      case _Fetch(:final name, :final page):
        _searchDebounce?.cancel();
        _searchDebounce = null;
        if (page == 1) {
          await _fetchFirst(name.trim(), emit);
        } else if (state case final CharacterLoaded loaded
            when loaded.query == name.trim() && loaded.nextPage == page) {
          await _fetchNext(loaded, emit);
        }
      case _Refresh():
        if (state is CharacterRefreshing) return;
        _searchDebounce?.cancel();
        _searchDebounce = null;
        await _fetchFirst(state.query, emit, refreshing: true);
      case _NextPage():
        if (state case final CharacterLoaded loaded
            when loaded.pageError == null) {
          await _fetchNext(loaded, emit);
        }
      case _Retry():
        switch (state) {
          case final CharacterLoaded loaded when loaded.pageError != null:
            await _fetchNext(loaded, emit);
          case CharacterError(:final query):
            await _fetchFirst(query, emit);
          default:
            break;
        }
    }
  }

  Future<void> _fetchFirst(
    String query,
    Emitter<CharacterState> emit, {
    bool refreshing = false,
  }) async {
    final requestId = ++_requestId;
    final characters = switch (state) {
      CharacterLoaded(:final characters) ||
      CharacterPaginating(:final characters) => characters,
      _ => const <Character>[],
    };
    emit(
      refreshing
          ? CharacterState.refreshing(query: query, characters: characters)
          : CharacterState.loading(query: query),
    );
    try {
      final response = await _repo.fetch(name: query, page: 1);
      if (emit.isDone || requestId != _requestId) return;
      final unique = {for (final item in response.results) item.id: item};
      emit(
        unique.isEmpty
            ? CharacterState.empty(query: query)
            : CharacterState.loaded(
                query: query,
                characters: unique.values.toList(),
                nextPage: response.info.next == null ? null : 2,
              ),
      );
    } catch (error, stackTrace) {
      if (emit.isDone || requestId != _requestId) return;
      addError(error, stackTrace);
      emit(CharacterState.error(query: query, message: _message(error)));
    }
  }

  Future<void> _fetchNext(
    CharacterLoaded loaded,
    Emitter<CharacterState> emit,
  ) async {
    final page = loaded.nextPage;
    if (page == null) return;

    final requestId = ++_requestId;
    emit(
      CharacterState.paginating(
        query: loaded.query,
        characters: loaded.characters,
      ),
    );
    try {
      final response = await _repo.fetch(name: loaded.query, page: page);
      if (emit.isDone || requestId != _requestId) return;
      final unique = {for (final item in loaded.characters) item.id: item};
      for (final item in response.results) {
        unique.putIfAbsent(item.id, () => item);
      }
      emit(
        loaded.copyWith(
          characters: unique.values.toList(),
          nextPage: response.info.next == null ? null : page + 1,
          pageError: null,
        ),
      );
    } catch (error, stackTrace) {
      if (emit.isDone || requestId != _requestId) return;
      addError(error, stackTrace);
      emit(loaded.copyWith(pageError: _message(error)));
    }
  }

  String _message(Object error) => switch (error) {
    CharacterRequestException(:final message) => message,
    _ => 'Could not load characters.',
  };

  @override
  CharacterState fromJson(Map<String, dynamic> json) {
    final query = json['query'] as String;
    final characters = (json['characters'] as List?)
        ?.map((item) => Character.fromJson(item as Map<String, dynamic>))
        .toList();
    if (characters == null) return CharacterState.initial(query: query);
    if (characters.isEmpty) return CharacterState.empty(query: query);
    return CharacterState.loaded(
      query: query,
      characters: characters,
      nextPage: json['nextPage'] as int?,
    );
  }

  @override
  Map<String, dynamic>? toJson(CharacterState state) => switch (state) {
    CharacterLoaded(:final query, :final characters, :final nextPage) => {
      'query': query,
      'characters': characters.map((character) => character.toJson()).toList(),
      'nextPage': nextPage,
    },
    CharacterEmpty(:final query) => {'query': query, 'characters': []},
    CharacterLoading(:final query) => {'query': query},
    _ => null,
  };

  @override
  Future<void> close() {
    _searchDebounce?.cancel();
    _requestId++;
    return super.close();
  }
}
