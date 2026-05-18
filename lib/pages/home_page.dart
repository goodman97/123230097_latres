import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/menu_card.dart';
import 'list_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String username = '';

  Future<void> getUsername() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      username = prefs.getString('username') ?? '';
    });
  }

  @override
  void initState() {
    super.initState();
    getUsername();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'News App',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            Text(
              'Hai, $username!',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 40),

            MenuCard(
              title: 'News',
              description: 'Berita terbaru dan rekomendasi harian.',
              imageUrl: 'https://picsum.photos/seed/news/80/80',
              onTap: () {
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

            MenuCard(
              title: 'Blog',
              description: 'Tulisan opini dan cerita menarik.',
              imageUrl: 'https://picsum.photos/seed/blog/80/80',
              onTap: () {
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

            MenuCard(
              title: 'Report',
              description: 'Laporan mendalam dan analisis data.',
              imageUrl: 'https://picsum.photos/seed/report/80/80',
              onTap: () {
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