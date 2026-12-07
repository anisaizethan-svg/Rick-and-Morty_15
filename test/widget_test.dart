import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:rick_and_morty_15/data/repositories/character_repo.dart';
import 'package:rick_and_morty_15/main.dart';

import 'character_test.dart' show response;

void main() {
  testWidgets('search field drives the BLoC and clearing restores the list', (
    tester,
  ) async {
    HydratedBloc.storage = _MemoryStorage();
    final queries = <String?>[];
    await tester.pumpWidget(
      RickAndMortyApp(
        createRepository: () => CharacterRepo(
          MockClient((request) async {
            final query = request.url.queryParameters['name'];
            queries.add(query);
            return query == null ? response([1]) : http.Response('{}', 404);
          }),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Rick and Morty'), findsOneWidget);
    expect(find.text('Search Name'), findsOneWidget);
    expect(find.text('Character 1'), findsOneWidget);

    final field = find.byType(TextField);
    await tester.enterText(field, 'q');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('No characters found.'), findsOneWidget);

    await tester.enterText(field, '');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Character 1'), findsOneWidget);
    expect(queries, [null, 'q', null]);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}

class _MemoryStorage implements Storage {
  final _values = <String, dynamic>{};

  @override
  dynamic read(String key) => _values[key];

  @override
  Future<void> write(String key, dynamic value) async => _values[key] = value;

  @override
  Future<void> delete(String key) async => _values.remove(key);

  @override
  Future<void> clear() async => _values.clear();

  @override
  Future<void> close() async => clear();
}
