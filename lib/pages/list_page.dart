// Mengimpor paket Flutter untuk widget dan Material Design.
import 'package:flutter/material.dart';
// Model Artikel yang digunakan untuk menampilkan data pada list.
import '../models/article_model.dart';
// Service API untuk mengambil data artikel.
import '../services/api_service.dart';
// Halaman detail yang dituju saat item list ditekan.
import 'detail_page.dart';

// Widget halaman daftar artikel berdasarkan kategori menu.
class ListPage extends StatefulWidget {
  // Parameter menu yang menentukan kategori data.
  final String menu;

  const ListPage({
    super.key,
    required this.menu,
  });

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  // Future untuk menampung hasil pemanggilan API.
  late Future<List<ArticleModel>> futureData;

  @override
  void initState() {
    super.initState();
    // Ambil data artikel sesuai kategori menu saat halaman dibuat.
    futureData = ApiService.fetchData(widget.menu);
  }

  @override
  Widget build(BuildContext context) {
    // Build halaman daftar artikel dengan AppBar dan FutureBuilder.
    return Scaffold(
      // AppBar dengan teks kategori sesuai menu.
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title: Text(
          widget.menu,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: FutureBuilder<List<ArticleModel>>(
        future: futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('Data kosong'),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];

              return Card(
                margin: const EdgeInsets.all(12),
                elevation: 5,
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.all(10),

                  leading: Image.network(
                    item.imageUrl,
                    width: 80,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                      );
                    },
                  ),

                  title: Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  subtitle: Text(item.newsSite),

                  trailing:
                      const Icon(Icons.arrow_forward),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(
                          article: item,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}