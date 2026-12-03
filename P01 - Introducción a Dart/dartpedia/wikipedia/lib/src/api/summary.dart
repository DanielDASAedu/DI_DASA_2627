import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../model/summary.dart';

Future<Summary> getRandomArticleSummary() async {
  final Uri url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/random/summary',
  );
  final http.Response response = await http.get(url);
  if (response.statusCode == 200) {
    final Map<String, Object?> jsonData =
        jsonDecode(response.body) as Map<String, Object?>;
    return Summary.fromJson(jsonData);
  } else {
    throw HttpException(
      '[WikipediaApiClient.getRandomArticleSummary] '
      'statusCode=${response.statusCode}, body=${response.body}',
    );
  }
}

Future<Summary> getArticleSummaryByTitle(String articleTitle) async {
  final Uri url = Uri.https(
    'en.wikipedia.org',
    '/api/rest_v1/page/summary/$articleTitle',
  );
  final http.Response response = await http.get(url);
  if (response.statusCode == 200) {
    final Map<String, Object?> jsonData =
        jsonDecode(response.body) as Map<String, Object?>;
    return Summary.fromJson(jsonData);
  } else {
    throw HttpException(
      '[WikipediaApiClient.getArticleSummaryByTitle] '
      'statusCode=${response.statusCode}, body=${response.body}',
    );
  }
}
