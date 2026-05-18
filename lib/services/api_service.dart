// Mengimpor dukungan JSON decoding.
import 'dart:convert';
// Mengimpor paket HTTP untuk request jaringan.
import 'package:http/http.dart' as http;
// Model Artikel untuk memetakan response API.
import '../models/article_model.dart';

// Service untuk memanggil API dan mengembalikan data artikel.
class ApiService {
  static const String baseUrl =
      'https://api.spaceflightnewsapi.net/v4';

  /// Mengambil data artikel dari API berdasarkan kategori menu.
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