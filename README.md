# Ujian Praktikum Pemrograman Mobile - Paket 3 (Set B)

Aplikasi **Campus Lost & Found (Barang Hilang & Ditemukan Kampus)** dikembangkan untuk memenuhi Ujian Praktikum Pemrograman Mobile (Set B).

## Identitas Mahasiswa

- **Nama Lengkap**: Nadhif Shoeema Goldist
- **NIM**: 20240801085
- **Kategori NIM**: NIM Ganjil (Akhiran 085)
- **Kelas**: KH002
- **Paket Soal**: Paket 3 (Set B) - Barang Hilang & Ditemukan Kampus
- **Nama Repositori**: `ujian-praktikum-pemmob-k2-20240801085`

---

## Ketentuan Implementasi NIM Ganjil (Akhiran 085)

| Aspek | Implementasi NIM Ganjil (`085`) |
| :--- | :--- |
| **Identitas UI (AppBar)** | Diawali `'#085 \| Campus Lost & Found'` |
| **Layout Tampilan Data** | **`GridView` (2 Kolom)** dengan Card ber-border khas NIM Ganjil |
| **Pola Navigasi Utama** | **Navigation Drawer** (menu samping/hamburger menu) |
| **Thematic Design** | Bernuansa **Oranye / Amber** (`Colors.deepOrange` / `Colors.amber`) dengan switch Light/Dark mode |
| **Bahasa Default (i18n)** | **Bahasa Indonesia (`id`)** dengan tombol pengubah ke Bahasa Inggris (`en`) |
| **Data Uji Input (POST)** | Wajib mencantumkan **NIM `085`** pada kolom Nama Barang |

---

## Rincian Halaman Inti Aplikasi

1. **Halaman 1: Splash / Onboarding (`SplashScreen`)**
   - Menampilkan identitas mahasiswa (Nama, NIM 20240801085, Paket 3 Set B).
   - Tombol "Masuk Layanan Lost & Found" untuk menuju Halaman Utama.

2. **Halaman 2: Utama Daftar Barang (`HomeScreen`)**
   - AppBar berformat `#085 | Campus Lost & Found` dilengkapi switch Light/Dark Theme.
   - Menggunakan **GridView 2 Kolom** untuk menampilkan daftar barang berstatus Hilang atau Ditemukan.
   - Menggunakan **Navigation Drawer** untuk navigasi menu.
   - Ringkasan statistik cepat jumlah barang Hilang vs Ditemukan.
   - FloatingActionButton untuk membuat laporan baru.

3. **Halaman 3: Buat Laporan Barang (`AddReportScreen`)**
   - Form input Nama Barang (validasi wajib menyertakan NIM `085`).
   - Form input Deskripsi Ciri-Ciri.
   - Switch status awal (Hilang / Ditemukan).
   - Tombol **Ambil Koordinat Lokasi LBS** via `geolocator` (dengan fallback koordinat kampus).
   - Tombol Simpan Laporan (POST ke REST API & simpan persisten ke database lokal `lost_items.json`).

4. **Halaman Detail & Rekapitulasi (`DetailSummaryScreen`)**
   - Rincian detail barang, koordinat LBS, toggle status Hilang <-> Ditemukan, tombol Hapus (DELETE API), dan Profil Mahasiswa.

---

## Arsitektur & Teknologi

- **State Management**: `provider` (`ChangeNotifierProvider`)
- **REST API**: `http` (GET 5 items awal dari `https://jsonplaceholder.typicode.com/comments?_limit=5`, POST new report, DELETE item)
- **Local Persistence**: `path_provider` (Menyimpan daftar ke `lost_items.json`)
- **Location Based Service (LBS)**: `geolocator`
- **Internationalization (i18n)**: `flutter_localizations` & `intl` (Default: Indonesia `id`, opsi: English `en`)

---

## Petunjuk Menjalankan Aplikasi

1. **Jalankan Aplikasi**:
   ```bash
   flutter run
   ```

2. **Analisis Kode**:
   ```bash
   flutter analyze
   ```

3. **Pengujian**:
   ```bash
   flutter test
   ```

4. **Build APK Release**:
   ```bash
   flutter build apk --release
   ```
