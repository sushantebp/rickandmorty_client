import 'package:fpdart/fpdart.dart';
import 'package:rickandmorty_client/core/failure/failure.dart';

import '../entity/character_entity.dart';

abstract class CharacterRepository {
  Future<Either<Failure, List<CharacterEntity>>> getCharacters({int page = 1});
}
