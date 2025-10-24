part of 'character_cubit.dart';

@freezed
class CharacterState with _$CharacterState {
  const factory CharacterState.initial() = _Initial;
  const factory CharacterState.loading() = _Loading;
  const factory CharacterState.loaded({
    required List<CharacterEntity> characters,
  }) = _Loaded;
  const factory CharacterState.failure({required String message}) = _Failure;
}
