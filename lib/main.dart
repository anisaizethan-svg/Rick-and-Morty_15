import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'bloc_observable.dart';
import 'data/repositories/character_repo.dart';
import 'ui/pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = BlocObservable();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: kIsWeb
        ? HydratedStorageDirectory.web
        : HydratedStorageDirectory(
            (await getApplicationSupportDirectory()).path,
          ),
  );
  runApp(RickAndMortyApp(createRepository: () => CharacterRepo(http.Client())));
}

class RickAndMortyApp extends StatelessWidget {
  const RickAndMortyApp({super.key, required this.createRepository});

  final CharacterRepo Function() createRepository;

  @override
  Widget build(BuildContext context) {
    const gray = Color(0xFF555555);
    return MaterialApp(
      title: 'Rick and Morty',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF212121),
        cardColor: gray,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          secondary: Colors.white70,
          surface: gray,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: gray,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontFamily: 'serif',
          ),
        ),
      ),
      home: HomePage(createRepository: createRepository),
    );
  }
}
