import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:rick_and_morty_15/bloc/character_bloc.dart';
import 'package:rick_and_morty_15/data/models/character.dart';
import 'package:rick_and_morty_15/data/repositories/character_repo.dart';

Map<String, Object> characterJson(int id) => {
  'id': id,
  'name': 'Character $id',
  'status': 'Alive',
  'species': 'Human',
  'gender': 'Male',
  'image': 'https://rickandmortyapi.com/api/character/avatar/$id.jpeg',
  'type': '',
  'origin': {'name': 'Earth', 'url': ''},
  'location': {'name': 'Citadel', 'url': ''},
};

http.Response response(List<int> ids, {String? next}) => http.Response(
  jsonEncode({
    'info': {'count': ids.length, 'pages': next == null ? 1 : 2, 'next': next},
    'results': ids.map(characterJson).toList(),
  }),
  200,
);

Future<T> until<T extends CharacterState>(
  CharacterBloc bloc, [
  bool Function(T)? predicate,
]) async {
  bool matches(CharacterState state) =>
      state is T && (predicate == null || predicate(state));

  if (matches(bloc.state)) return bloc.state as T;
  return await bloc.stream
          .firstWhere(matches)
          .timeout(const Duration(seconds: 5))
      as T;
}

void main() {
  test('API model round-trips nested JSON and supports copyWith', () {
    final payload = {
      'info': {'count': 1, 'pages': 1, 'next': null, 'prev': null},
      'results': [characterJson(1)],
    };
    final page = Results.fromJson(payload);
    expect(page.toJson(), payload);
    expect(page.results.single.location.name, 'Citadel');
    expect(page.results.single.copyWith(name: 'Rick').name, 'Rick');
    expect(() => page.results.clear(), throwsUnsupportedError);
  });

  group('CharacterBloc', () {
    late Directory directory;
    late HydratedStorage storage;

    setUp(() async {
      directory = await Directory.systemTemp.createTemp('rm15_test_');
      storage = await HydratedStorage.build(
        storageDirectory: HydratedStorageDirectory(directory.path),
      );
    });

    tearDown(() async {
      await storage.close();
      await directory.delete(recursive: true);
    });

    CharacterBloc create(Future<http.Response> Function(http.Request) handler) {
      final repo = CharacterRepo(MockClient(handler));
      final bloc = CharacterBloc(repo, storage: storage);
      addTearDown(() async {
        if (!bloc.isClosed) await bloc.close();
        repo.close();
      });
      return bloc;
    }

    test('loads, appends unique results once and refreshes page one', () async {
      final pages = <String?>[];
      final secondPage = Completer<http.Response>();
      final bloc = create((request) async {
        final page = request.url.queryParameters['page'];
        pages.add(page);
        return page == '1' ? response([1], next: 'page=2') : secondPage.future;
      });
      await until<CharacterLoaded>(bloc);
      bloc
        ..add(const CharacterEvent.nextPage())
        ..add(const CharacterEvent.nextPage());
      await until<CharacterPaginating>(bloc);
      secondPage.complete(response([1, 2]));
      final loaded = await until<CharacterLoaded>(bloc);
      expect(loaded.characters.map((character) => character.id), [1, 2]);
      expect(loaded.nextPage, isNull);
      bloc.add(const CharacterEvent.refresh());
      await until<CharacterRefreshing>(bloc);
      final refreshed = await until<CharacterLoaded>(bloc);
      expect(refreshed.characters.single.id, 1);
      expect(pages, ['1', '2', '1']);
      await bloc.close();
    });

    test(
      'debounces, ignores a stale response, handles 404 and clears search',
      () async {
        final slow = Completer<http.Response>();
        final queries = <String?>[];
        final bloc = create((request) async {
          final query = request.url.queryParameters['name'];
          queries.add(query);
          return switch (query) {
            'Rick' => slow.future,
            'q' => http.Response('{"error":"There is nothing here"}', 404),
            _ => response([1]),
          };
        });
        await until<CharacterLoaded>(bloc);
        bloc
          ..add(const CharacterEvent.searchChanged('R'))
          ..add(const CharacterEvent.searchChanged('Rick'));
        await Future<void>.delayed(const Duration(milliseconds: 500));
        expect(queries, [null, 'Rick']);
        bloc.add(const CharacterEvent.searchChanged('q'));
        await until<CharacterLoading>(bloc, (state) => state.query == 'q');
        slow.complete(response([2]));
        expect((await until<CharacterEmpty>(bloc)).query, 'q');
        bloc.add(const CharacterEvent.searchChanged(''));
        expect((await until<CharacterLoaded>(bloc)).query, '');
        expect(queries, [null, 'Rick', 'q', null]);
        await bloc.close();
      },
    );

    test('retries initial and pagination errors', () async {
      final attempts = <String, int>{};
      final bloc = create((request) async {
        final page = request.url.queryParameters['page']!;
        final attempt = attempts.update(
          page,
          (number) => number + 1,
          ifAbsent: () => 1,
        );
        if (attempt == 1) throw http.ClientException('Offline');
        return page == '1' ? response([1], next: 'page=2') : response([2]);
      });
      expect((await until<CharacterError>(bloc)).message, contains('internet'));
      bloc.add(const CharacterEvent.retry());
      await until<CharacterLoaded>(bloc);
      bloc.add(const CharacterEvent.nextPage());
      final pageError = await until<CharacterLoaded>(
        bloc,
        (state) => state.pageError != null,
      );
      expect(pageError.characters.single.id, 1);
      bloc.add(const CharacterEvent.retry());
      final loaded = await until<CharacterLoaded>(
        bloc,
        (state) => state.characters.length == 2,
      );
      expect(loaded.nextPage, isNull);
      expect(attempts, {'1': 2, '2': 2});
      await bloc.close();
    });

    test('restores search and results from storage without fetching', () async {
      final first = create((request) async {
        final query = request.url.queryParameters['name'];
        final page = request.url.queryParameters['page'];
        return switch ((query, page)) {
          ('Baby', '1') => response([2], next: 'page=2'),
          ('Baby', '2') => response([3]),
          _ => response([1]),
        };
      });
      await until<CharacterLoaded>(first);
      first.add(const CharacterEvent.searchChanged('Baby'));
      await until<CharacterLoaded>(first, (state) => state.query == 'Baby');
      first.add(const CharacterEvent.nextPage());
      final saved = await until<CharacterLoaded>(
        first,
        (state) => state.characters.length == 2,
      );
      await first.close();
      await storage.close();
      storage = await HydratedStorage.build(
        storageDirectory: HydratedStorageDirectory(directory.path),
      );
      var requested = false;
      final restored = create((_) async {
        requested = true;
        return response([1]);
      });
      expect(restored.state, saved);
      await Future<void>.delayed(Duration.zero);
      expect(requested, isFalse);
      await restored.close();
    });
  });
}
