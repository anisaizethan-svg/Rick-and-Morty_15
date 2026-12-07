part of 'character_bloc.dart';

@freezed
sealed class CharacterState with _$CharacterState {
  const factory CharacterState.initial({@Default('') String query}) =
      CharacterInitial;
  const factory CharacterState.loading({required String query}) =
      CharacterLoading;
  const factory CharacterState.loaded({
    required String query,
    required List<Character> characters,
    required int? nextPage,
    String? pageError,
  }) = CharacterLoaded;
  const factory CharacterState.refreshing({
    required String query,
    required List<Character> characters,
  }) = CharacterRefreshing;
  const factory CharacterState.paginating({
    required String query,
    required List<Character> characters,
  }) = CharacterPaginating;
  const factory CharacterState.empty({required String query}) = CharacterEmpty;
  const factory CharacterState.error({
    required String query,
    required String message,
  }) = CharacterError;
}
