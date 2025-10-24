import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:rickandmorty_client/core/di/sl.dart';
import 'package:rickandmorty_client/core/network/graph_ql_client.dart';
import 'package:rickandmorty_client/core/router/app_router.dart';
import 'package:rickandmorty_client/features/main/domain/repository/character_repository.dart';
import 'package:rickandmorty_client/features/main/presentation/cubit/character_cubit.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  setupLocator();
  GraphQLClient.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CharacterCubit(sl<CharacterRepository>())),
      ],
      child: const RickAndMortyClient(),
    );
  }
}

class RickAndMortyClient extends StatelessWidget {
  const RickAndMortyClient({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.instance.config(),
    );
  }
}
