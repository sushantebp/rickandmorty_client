import 'package:get_it/get_it.dart';

import 'package:rickandmorty_client/core/network/graph_ql_client.dart';
import 'package:rickandmorty_client/core/services/dio_service.dart';
import 'package:rickandmorty_client/features/main/data/repository/character_repository_impl.dart';
import 'package:rickandmorty_client/features/main/domain/repository/character_repository.dart';
import 'package:rickandmorty_client/features/main/presentation/cubit/character_cubit.dart';

final GetIt sl = GetIt.instance;

void setupLocator() {
  // Register service singletons
  sl.registerSingleton<DioService>(DioService());
  sl.registerSingleton<GraphQLClient>(GraphQLClient());

  // Register repository - lazy so it initializes only on first use
  sl.registerLazySingleton<CharacterRepository>(
    () => CharacterRepositoryImpl(sl<GraphQLClient>()),
  );

  // Register Cubit - as factory to provide new instances
  sl.registerFactory<CharacterCubit>(
    () => CharacterCubit(sl<CharacterRepository>()),
  );
}
