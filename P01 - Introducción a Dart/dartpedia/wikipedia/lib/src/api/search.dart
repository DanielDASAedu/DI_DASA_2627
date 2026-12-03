
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/search_results.dart';

Future<SearchResults> search(String searchTerm) async {
  final Uri url = Uri.https(
    'en.wikipedia.org',
    '/w/api.php',
    <String, Object?>{
      'action': 'opensearch',
      'format': 'json',
      'search': searchTerm,
    },
  );
  final http.Response response = await http.get(url);
  if (response.statusCode == 200) {
    final List<Object?> jsonData =
        jsonDecode(response.body) as List<Object?>;
    return SearchResults.fromJson(jsonData);
  } else {
    throw HttpException(
      '[WikipediaApiClient.search] '
      'statusCode=${response.statusCode}, '
      'body=${response.body}',
    );
  }
}
