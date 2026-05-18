# Latress

A Flutter news app prototype with login, category menu, API data fetching, and article detail view.

## Struktur Utama

- `lib/main.dart` - entry point aplikasi dan pengecekan login.
- `lib/pages/login_page.dart` - halaman login user.
- `lib/pages/register_page.dart` - halaman pendaftaran akun.
- `lib/pages/home_page.dart` - halaman utama dengan menu `News`, `Blog`, `Report`.
- `lib/pages/list_page.dart` - daftar artikel berdasarkan kategori.
- `lib/pages/detail_page.dart` - halaman detail artikel.
- `lib/widgets/menu_card.dart` - komponen kartu menu dengan gambar dan deskripsi.
- `lib/services/api_service.dart` - pemanggilan API untuk mengambil data.
- `lib/models/article_model.dart` - model data artikel.

## Penjelasan Fungsi dan File

### `lib/main.dart`
- `main()`
  - Menjalankan aplikasi dengan `runApp(const MyApp())`.
- `MyApp.checkLogin()`
  - Mengambil nilai `isLogin` dari `SharedPreferences`.
  - Mengembalikan `true` jika user sudah login, `false` jika belum.
- `build()`
  - Menggunakan `FutureBuilder` untuk menunggu hasil `checkLogin()`.
  - Menampilkan `HomePage` jika sudah login, `LoginPage` jika belum.

### `lib/pages/login_page.dart`
- `LoginPage` / `_LoginPageState`
  - Menyediakan input `username` dan `password`.
- `login()`
  - Membaca akun yang tersimpan dari `SharedPreferences`.
  - Jika input cocok, menyimpan `isLogin = true` dan pindah ke `HomePage`.
  - Jika tidak cocok, menampilkan snack bar `Login gagal`.
- `build()`
  - Menampilkan form login dan tombol menuju `RegisterPage`.

### `lib/pages/register_page.dart`
- `RegisterPage` / `_RegisterPageState`
  - Menyediakan input `username` dan `password`.
- `register()`
  - Menyimpan data akun ke `SharedPreferences`.
  - Menampilkan snack bar `Register berhasil`.
  - Kembali ke halaman login.
- `build()`
  - Menampilkan form pendaftaran.

### `lib/pages/home_page.dart`
- `HomePage` / `_HomePageState`
  - Menampilkan sapaan user berdasarkan `username` dari `SharedPreferences`.
- `getUsername()`
  - Mengambil `username` tersimpan dan memanggil `setState()`.
- `build()`
  - Menampilkan tiga `MenuCard` (`News`, `Blog`, `Report`).
  - Setiap kartu berisi gambar, judul, deskripsi, dan aksi `onTap` ke `ListPage`.

### `lib/widgets/menu_card.dart`
- `MenuCard` widget
  - Properti: `title`, `description`, `imageUrl`, `onTap`.
  - Jika `imageUrl` tidak null, menampilkan gambar network.
  - Jika `imageUrl` null, menampilkan icon default.
  - Menampilkan judul dan deskripsi singkat.

### `lib/pages/list_page.dart`
- `ListPage` / `_ListPageState`
  - Menerima `menu` sebagai parameter (kategori).
- `initState()`
  - Memanggil `ApiService.fetchData(widget.menu)`.
- `build()`
  - Menampilkan `AppBar` dengan teks kategori.
  - Menggunakan `FutureBuilder` untuk render:
    - loading spinner saat menunggu data,
    - pesan error jika terjadi kesalahan,
    - pesan `Data kosong` jika hasil kosong,
    - daftar artikel jika data tersedia.
- `ListView.builder`
  - Menampilkan `Card` untuk setiap artikel.
  - `ListTile` dengan `leading` gambar, `title`, `subtitle`, dan `onTap` ke `DetailPage`.

### `lib/pages/detail_page.dart`
- `DetailPage` stateless widget
  - Menerima objek `ArticleModel article`.
- `openUrl()`
  - Membuka URL artikel di browser memakai `url_launcher`.
- `build()`
  - Menampilkan gambar besar, judul, sumber, tanggal, dan ringkasan.
  - Floating button untuk membuka link artikel.

### `lib/services/api_service.dart`
- `ApiService.fetchData(String menu)`
  - Menentukan endpoint API berdasarkan input `menu`:
    - `News` → `articles`
    - `Blog` → `blogs`
    - `Report` → `reports`
  - Memanggil `GET https://api.spaceflightnewsapi.net/v4/{endpoint}/`.
  - Mengurai JSON dan mengembalikan daftar `ArticleModel`.
  - Melempar exception jika status code bukan 200.

### `lib/models/article_model.dart`
- `ArticleModel` class
  - Properti: `id`, `title`, `imageUrl`, `summary`, `newsSite`, `publishedAt`, `url`.
- `ArticleModel.fromJson()`
  - Membuat objek model dari data JSON API.
  - Menggunakan `json['field'] ?? ''` untuk nilai opsional.

## Catatan
- Data login disimpan lokal di `SharedPreferences`.
- `MenuCard` menggunakan gambar network untuk ilustrasi menu.
- `ListPage` bergantung pada API publik `spaceflightnewsapi.net`.
- Jika API tidak tersedia, akan muncul pesan error.
