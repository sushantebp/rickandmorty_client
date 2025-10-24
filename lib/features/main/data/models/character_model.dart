import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rickandmorty_client/features/main/graphql/__generated__/get_characters.data.gql.dart';
import '../../domain/entity/character_entity.dart';

part 'character_model.freezed.dart';

@freezed
abstract class CharacterModel with _$CharacterModel implements CharacterEntity {
  const factory CharacterModel({
    required int id,
    required String name,
    required String status,
    required String species,
    required String image,
  }) = _CharacterModel;

  factory CharacterModel.fromGraphQL(
    GGetCharactersData_characters_results data,
  ) {
    return CharacterModel(
      id: int.tryParse(data.id ?? '') ?? 0,
      name: data.name ?? '',
      status: data.status ?? '',
      species: data.species ?? '',
      image: data.image ?? '',
    );
  }
}
