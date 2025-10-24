import 'package:fpdart/fpdart.dart';

import 'package:rickandmorty_client/core/failure/failure.dart';
import 'package:rickandmorty_client/core/network/graph_ql_client.dart';
import 'package:rickandmorty_client/features/main/data/models/character_model.dart';
import 'package:rickandmorty_client/features/main/data/models/mapping/character_model_mapping.dart';
import 'package:rickandmorty_client/features/main/domain/entity/character_entity.dart';
import 'package:rickandmorty_client/features/main/domain/repository/character_repository.dart';
import 'package:rickandmorty_client/features/main/graphql/__generated__/get_characters.data.gql.dart';
import 'package:rickandmorty_client/features/main/graphql/__generated__/get_characters.req.gql.dart';

class CharacterRepositoryImpl extends CharacterRepository {
  final GraphQLClient client;
  CharacterRepositoryImpl(this.client);
  @override
  Future<Either<Failure, List<CharacterEntity>>> getCharacters({
    int page = 1,
  }) async {
    try {
      final request = GGetCharactersReq((b) => b..vars.page = page);
      final response = await client.request(request).first;

      if (response.hasErrors) {
        return Left(NetworkFailure(response.graphqlErrors.toString()));
      }

      final results = response.data?.characters?.results;

      if (results == null) {
        return Left(UnexpectedFailure("No characters found"));
      }

      final characterModels = results
          .whereType<GGetCharactersData_characters_results>()
          .map((json) => CharacterModel.fromGraphQL(json))
          .toList();

      final characters = characterModels
          .map((model) => model.toEntity())
          .toList();

      return Right(characters);
    } catch (e) {
      throw Left(UnexpectedFailure(e.toString()));
    }
  }
}
