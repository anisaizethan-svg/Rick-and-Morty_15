part of 'character_bloc.dart';

@freezed
sealed class CharacterEvent with _$CharacterEvent {
  const factory CharacterEvent.fetch({
    required String name,
    @Default(1) int page,
  }) = _Fetch;
  const factory CharacterEvent.searchChanged(String name) = _SearchChanged;
  const factory CharacterEvent.debouncedSearch(String name, int requestId) =
      _DebouncedSearch;
  const factory CharacterEvent.refresh() = _Refresh;
  const factory CharacterEvent.nextPage() = _NextPage;
  const factory CharacterEvent.retry() = _Retry;
}
