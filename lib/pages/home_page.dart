// Mengimpor paket Flutter untuk widget dan Material Design.
import 'package:flutter/material.dart';
// Mengimpor paket SharedPreferences untuk menyimpan data login secara lokal.
import 'package:shared_preferences/shared_preferences.dart';
// Mengimpor widget MenuCard untuk tampilan kartu di halaman utama.
import '../widgets/menu_card.dart';
// Mengimpor halaman untuk menampilkan daftar artikel berdasarkan menu.
import 'list_page.dart';

// Widget halaman utama yang dapat berubah state.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// State dari HomePage yang menyimpan data username.
class _HomePageState extends State<HomePage> {
  // Menyimpan username yang diambil dari SharedPreferences.
  String username = '';

  /// Ambil username yang tersimpan dari SharedPreferences.
  Future<void> getUsername() async {
    // Dapatkan instance SharedPreferences.
    final prefs = await SharedPreferences.getInstance();

    // Perbarui state aplikasi dengan username dari SharedPreferences.
    setState(() {
      username = prefs.getString('username') ?? '';
    });
  }

  @override
  void initState() {
    // Panggil initState pada class induk.
    super.initState();
    // Ambil username segera setelah widget dibangun.
    getUsername();
  }

  @override
  Widget build(BuildContext context) {
    // Build tampilan halaman utama dengan sapaan dan menu kategori.
    return Scaffold(
      // Set warna latar halaman utama.
      backgroundColor: Colors.white,

      appBar: AppBar(
        // Warna latar AppBar hitam.
        backgroundColor: Colors.black,
        // Hilangkan bayangan bawah AppBar.
        elevation: 0,
        // Judul AppBar berada di tengah.
        centerTitle: true,
        title: const Text(
          'News App',
          style: TextStyle(
            // Warna teks judul putih.
            color: Colors.white,
            // Tebal font medium.
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: Padding(
        // Memberikan ruang di semua sisi konten halaman.
        padding: const EdgeInsets.all(20),
        child: Column(
          // Menyusun widget secara vertikal dari kiri.
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Spasi atas sebelum teks sapaan.
            const SizedBox(height: 10),

            // Teks sapaan untuk user yang login.
            Text(
              'Hai, $username!',
              style: const TextStyle(
                // Ukuran font untuk teks sapaan.
                fontSize: 22,
                // Berat font agar teks lebih tegas.
                fontWeight: FontWeight.bold,
                // Warna teks sapaan hitam.
                color: Colors.black,
              ),
            ),

            // Jarak antara sapaan dan daftar menu.
            const SizedBox(height: 40),

            // MenuCard untuk kategori News.
            MenuCard(
              // Judul kartu menu News.
              title: 'News',
              // Deskripsi pendek yang muncul di bawah judul News.
              description: 'Berita terbaru dan rekomendasi harian.',
              // Gambar ilustrasi untuk kartu News.
              imageUrl: 'https://picsum.photos/seed/news/80/80',
              onTap: () {
                // Aksi saat kartu News ditekan.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListPage(
                      menu: 'News',
                    ),
                  ),
                );
              },
            ),

            // MenuCard untuk kategori Blog.
            MenuCard(
              // Judul kartu menu Blog.
              title: 'Blog',
              // Deskripsi pendek yang muncul di bawah judul Blog.
              description: 'Tulisan opini dan cerita menarik.',
              // Gambar ilustrasi untuk kartu Blog.
              imageUrl: 'https://picsum.photos/seed/blog/80/80',
              onTap: () {
                // Aksi navigasi ketika Blog dipilih.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListPage(
                      menu: 'Blog',
                    ),
                  ),
                );
              },
            ),

            // MenuCard untuk kategori Report.
            MenuCard(
              // Judul kartu menu Report.
              title: 'Report',
              // Deskripsi pendek yang muncul di bawah judul Report.
              description: 'Laporan mendalam dan analisis data.',
              // Gambar ilustrasi untuk kartu Report.
              imageUrl: 'https://picsum.photos/seed/report/80/80',
              onTap: () {
                // Aksi navigasi ketika Report dipilih.
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ListPage(
                      menu: 'Report',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}