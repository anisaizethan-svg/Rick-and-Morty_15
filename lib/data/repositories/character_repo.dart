import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/character.dart';

class CharacterRepo {
  CharacterRepo(this._client);

  final http.Client _client;

  Future<Results> fetch({required String name, required int page}) async {
    final uri = Uri.https('rickandmortyapi.com', '/api/character', {
      'page': page.toString(),
      if (name.isNotEmpty) 'name': name,
    });

    try {
      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: 15));
      if (response.statusCode == 404 && name.isNotEmpty) {
        return const Results(info: Info(count: 0, pages: 0), results: []);
      }
      if (response.statusCode != 200) {
        throw CharacterRequestException(
          'Could not load characters (HTTP ${response.statusCode}).',
        );
      }

      return Results.fromJson(
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>,
      );
    } on TimeoutException {
      throw const CharacterRequestException('The request timed out.');
    } on http.ClientException {
      throw const CharacterRequestException('Check your internet connection.');
    }
  }

  void close() => _client.close();
}

class CharacterRequestException implements Exception {
  const CharacterRequestException(this.message);

  final String message;
}
