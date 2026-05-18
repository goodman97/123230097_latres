// Mengimpor paket Flutter untuk widget dan Material Design.
import 'package:flutter/material.dart';
// Mengimpor paket url_launcher untuk membuka link browser.
import 'package:url_launcher/url_launcher.dart';
// Model artikel yang akan ditampilkan detailnya.
import '../models/article_model.dart';

// Halaman detail artikel yang menerima objek ArticleModel.
class DetailPage extends StatelessWidget {
  final ArticleModel article;

  const DetailPage({
    super.key,
    required this.article,
  });

  /// Membuka URL artikel di browser jika memungkinkan.
  Future<void> openUrl() async {
    final Uri uri = Uri.parse(article.url);

    if (!await launchUrl(uri)) {
      throw Exception('Tidak bisa membuka link');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Build tampilan detail artikel beserta tombol buka browser.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Detail",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Tombol mengarahkan user ke alamat artikel di browser.
      floatingActionButton: FloatingActionButton(
        onPressed: openUrl,
        child: const Icon(Icons.open_in_browser),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              /// IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  article.imageUrl,
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) {
                    return Container(
                      height: 220,
                      color: Colors.grey[300],
                      child: const Center(
                        child: Icon(
                          Icons.broken_image,
                          size: 50,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// TITLE
              Text(
                article.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              /// NEWS SITE
              Text(
                article.newsSite,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 8),

              /// DATE
              Text(
                article.publishedAt,
                style: TextStyle(
                  color: Colors.grey[700],
                ),
              ),

              const SizedBox(height: 20),

              /// SUMMARY
              Text(
                article.summary,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}