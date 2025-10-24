import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:rickandmorty_client/features/main/domain/entity/character_entity.dart';
import 'package:rickandmorty_client/features/main/domain/repository/character_repository.dart';

part 'character_state.dart';
part 'character_cubit.freezed.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final CharacterRepository repository;
  CharacterCubit(this.repository) : super(const CharacterState.initial());

   Future<void> fetchCharacters() async {
    emit(const CharacterState.loading());
    try {
      final results = await repository.getCharacters();

      results.fold(
        (failure) => emit(CharacterState.failure(message: failure.message)),
        (characters) => emit(CharacterState.loaded(characters: characters)),
      );
    } catch (e) {
      emit(CharacterState.failure(message: e.toString()));
    }
  }

 
}
