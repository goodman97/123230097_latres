/// Model data artikel yang digunakan di seluruh aplikasi.
class ArticleModel {
  // ID unik artikel dari API.
  final int id;
  // Judul artikel.
  final String title;
  // URL gambar artikel.
  final String imageUrl;
  // Ringkasan artikel.
  final String summary;
  // Nama sumber berita.
  final String newsSite;
  // Tanggal publikasi.
  final String publishedAt;
  // URL lengkap artikel.
  final String url;

  ArticleModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.summary,
    required this.newsSite,
    required this.publishedAt,
    required this.url,
  });

  /// Membuat instance ArticleModel dari JSON API.
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      id: json['id'],
      title: json['title'] ?? '',
      imageUrl: json['image_url'] ?? '',
      summary: json['summary'] ?? '',
      newsSite: json['news_site'] ?? '',
      publishedAt: json['published_at'] ?? '',
      url: json['url'] ?? '',
    );
  }
}