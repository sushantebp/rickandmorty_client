import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmorty_client/features/main/presentation/cubit/character_cubit.dart';

@RoutePage()
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final characterCubit = context.read<CharacterCubit>();
    return Scaffold(
      appBar: AppBar(title: const Text('Main Screen')),
      body: BlocBuilder<CharacterCubit, CharacterState>(
        builder: (context, state) {
          return state.when(
            initial: () => Center(child: Text('Welcome!')),
            loading: () =>
                const Center(child: CircularProgressIndicator.adaptive()),
            loaded: (characters) => ListView.builder(
              itemCount: characters.length,
              itemBuilder: (context, index) {
                final character = characters[index];
                return ListTile(
                  key: ValueKey(character.id),
                  leading: CircleAvatar(child: Image.network(character.image)),
                  title: Text(character.name),
                  subtitle: Text(character.status),
                  isThreeLine: true,
                );
              },
            ),
            failure: (message) => Center(child: Text('Error: $message')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => characterCubit.fetchCharacters(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
