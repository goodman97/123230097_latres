import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart';

class ApiService {
  static const String baseUrl =
      'https://api.spaceflightnewsapi.net/v4';

  static Future<List<ArticleModel>> fetchData(String menu) async {
    String endpoint = '';

    if (menu == 'News') {
      endpoint = 'articles';
    } else if (menu == 'Blog') {
      endpoint = 'blogs';
    } else {
      endpoint = 'reports';
    }

    final response = await http.get(
      Uri.parse('$baseUrl/$endpoint/'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List results = data['results'];

      return results
          .map((e) => ArticleModel.fromJson(e))
          .toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}