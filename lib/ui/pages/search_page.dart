import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/character_bloc.dart';
import '../../data/models/character.dart';
import '../widgets/custom_list_tile.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _scroll = ScrollController();
  late final CharacterBloc _bloc;
  late final TextEditingController _search;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<CharacterBloc>();
    _search = TextEditingController(text: _bloc.state.query);
    _scroll.addListener(_loadNearEnd);
    _checkAfterLayout();
  }

  @override
  void dispose() {
    _scroll.dispose();
    _search.dispose();
    super.dispose();
  }

  void _loadNearEnd() {
    if (!_scroll.hasClients || !_scroll.position.hasContentDimensions) return;
    if (_scroll.position.extentAfter > 200) return;
    if (_bloc.state case CharacterLoaded(nextPage: != null, pageError: null)) {
      _bloc.add(const CharacterEvent.nextPage());
    }
  }

  void _checkAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _loadNearEnd();
    });
  }

  Future<void> _refresh() async {
    final completed = _bloc.stream.firstWhere(
      (state) =>
          state is CharacterLoaded ||
          state is CharacterEmpty ||
          state is CharacterError,
      orElse: () => _bloc.state,
    );
    _bloc.add(const CharacterEvent.refresh());
    await completed;
  }

  void _retry() => _bloc.add(const CharacterEvent.retry());

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
          child: SizedBox(
            height: 52,
            child: TextField(
              controller: _search,
              onChanged: (value) =>
                  _bloc.add(CharacterEvent.searchChanged(value)),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Search Name',
                hintStyle: const TextStyle(color: Color(0xFFBDBDBD)),
                prefixIcon: const Icon(Icons.search, color: Color(0xFFBDBDBD)),
                filled: true,
                fillColor: Theme.of(context).cardColor,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: BlocListener<CharacterBloc, CharacterState>(
            listener: (context, state) {
              if (state is CharacterLoading &&
                  _scroll.hasClients &&
                  _scroll.position.hasContentDimensions &&
                  _scroll.offset != 0) {
                _scroll.jumpTo(0);
              }
              if (state is CharacterLoaded) _checkAfterLayout();
            },
            child: BlocBuilder<CharacterBloc, CharacterState>(
              builder: (context, state) {
                if (state
                    case CharacterLoaded(:final characters) ||
                        CharacterPaginating(:final characters) ||
                        CharacterRefreshing(:final characters)
                    when characters.isNotEmpty) {
                  return _list(state, characters);
                }
                final content = switch (state) {
                  CharacterError(:final message) => _error(message),
                  CharacterEmpty() => const Text('No characters found.'),
                  _ => const CircularProgressIndicator(),
                };
                return RefreshIndicator(
                  onRefresh: _refresh,
                  child: CustomScrollView(
                    controller: _scroll,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(child: content),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _list(CharacterState state, List<Character> characters) {
    final footer = switch (state) {
      CharacterPaginating() => const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: CircularProgressIndicator()),
      ),
      CharacterLoaded(pageError: final message?) => _error(message),
      _ => null,
    };
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView.separated(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(8),
        itemCount: characters.length + (footer == null ? 0 : 1),
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (index == characters.length) return footer!;
          final character = characters[index];
          return CustomListTile(
            key: ValueKey(character.id),
            character: character,
          );
        },
      ),
    );
  }

  Widget _error(String message) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          TextButton(onPressed: _retry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
