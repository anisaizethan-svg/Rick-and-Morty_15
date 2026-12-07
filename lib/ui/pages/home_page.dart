import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/character_bloc.dart';
import '../../data/repositories/character_repo.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.createRepository});

  final CharacterRepo Function() createRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (_) => createRepository(),
      dispose: (repository) => repository.close(),
      child: BlocProvider(
        create: (context) => CharacterBloc(context.read<CharacterRepo>()),
        child: Scaffold(
          appBar: AppBar(title: const Text('Rick and Morty')),
          body: const SafeArea(top: false, child: SearchPage()),
        ),
      ),
    );
  }
}
