# UTS Mobile Programming: Perfect Shoes 👟

Ini adalah proyek aplikasi Flutter untuk Ujian Tengah Semester (UTS) Mata Kuliah Mobile Programming.

---

## Tema dan Tujuan Aplikasi

Aplikasi **Perfect Shoes** ini adalah sebuah prototipe *Graphical User Interface* (GUI) untuk platform *e-commerce* yang berfokus pada penjualan sepatu, dikembangkan menggunakan *framework* Flutter. Tema *e-commerce* dipilih karena relevansinya yang tinggi dalam pengembangan aplikasi *mobile* dan menyediakan konteks yang ideal untuk menerapkan konsep-konsep fundamental Flutter.

Tujuan utama aplikasi ini adalah untuk mendemonstrasikan pemahaman dalam:
* Merancang tata letak (*layout*) yang responsif.
* Menggunakan berbagai *widget* Flutter.
* Mengimplementasikan navigasi antar halaman.
* Mengelola *state* sederhana (filter, search, pemilihan ukuran, keranjang belanja) menggunakan data *dummy*.

Proyek ini dibuat sebagai pemenuhan tugas Ujian Tengah Semester mata kuliah *Mobile Programming*.

---

## Daftar Halaman dan Fungsinya

Aplikasi ini terdiri dari 3 halaman utama yang saling terhubung melalui **Named Routes**:

### 1. Halaman Home (`/`)
* **Fungsi:** Menampilkan halaman beranda aplikasi. Menyajikan *search bar*, filter kategori *brand* (Adidas, Puma, dll.) yang dinamis, dan katalog produk sepatu dalam format *grid*.
* **Naviga:** Dilengkapi `BottomNavigationBar` untuk akses ke Halaman Keranjang. Setiap kartu produk (`ShoeCard`) dapat ditekan untuk berpindah ke Halaman Detail.

### 2. Halaman Detail (`/detail`)
* **Fungsi:** Menampilkan informasi rinci produk sepatu yang dipilih. Termasuk gambar, nama, *brand*, deskripsi, harga, dan pilihan ukuran yang interaktif.
* **Navigasi:** Memiliki tombol kembali, tombol ikon keranjang, dan tombol "Add to cart" yang fungsional (menambahkan item + ukuran ke keranjang global) dan mengarahkan ke Halaman Keranjang.

### 3. Halaman Keranjang (`/cart`)
* **Fungsi:** Menampilkan daftar produk yang ada di keranjang belanja (dari *state* global), termasuk ukuran terpilih dan total harga. Item dapat dihapus dari keranjang.
* **Navigasi:** Memiliki tombol kembali untuk kembali ke halaman sebelumnya.

---

## Langkah-langkah Menjalankan Aplikasi 🚀

Untuk menjalankan aplikasi **Perfect Shoes** ini di lingkungan lokal Anda:

1.  **Prasyarat:** Pastikan **Flutter SDK** terinstal dan *environment* pengembangan (Android Studio/VS Code + emulator/perangkat) sudah siap.
2.  **Clone Repositori:** Dapatkan kode sumber dengan melakukan `git clone` repositori ini.
3.  **Siapkan Aset Gambar:**
    * Buat folder `assets/images/` di direktori utama proyek.
    * Salin gambar-gambar berikut ke `assets/images/`:
        * `jordan_x.png`
        * `sky_moon.png`
        * `zoom_jr.png`
        * `running_air.png`
4.  **Daftarkan Aset:** Pastikan file `pubspec.yaml` memiliki entri berikut:
    ```yaml
    flutter:
      uses-material-design: true
      assets:
        - assets/images/
    ```
5.  **Instal Dependensi:** Buka terminal di direktori proyek dan jalankan:
    ```bash
    flutter pub get
    ```
6.  **Jalankan Aplikasi:** Pastikan emulator/perangkat terdeteksi (`flutter devices`), lalu jalankan:
    ```bash
    flutter run
    ```

Aplikasi akan di-*build* dan dijalankan di perangkat target Anda.