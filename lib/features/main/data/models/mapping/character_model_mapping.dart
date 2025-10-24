import 'package:rickandmorty_client/features/main/data/models/character_model.dart';
import 'package:rickandmorty_client/features/main/domain/entity/character_entity.dart';

extension CharacterModelMapping on CharacterModel {
  CharacterEntity toEntity() {
    return CharacterEntity(
      id: id,
      name: name,
      status: status,
      species: species,
      image: image,
    );
  }
}
