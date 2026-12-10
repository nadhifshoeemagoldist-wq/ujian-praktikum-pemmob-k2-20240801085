# Ujian Praktikum Pemrograman Mobile - Paket 3 (Set B)

Aplikasi Flutter **Campus Lost & Found** (Barang Hilang & Ditemukan Kampus).

## Identitas
- **Nama**: Nadhif Shoeema Goldist
- **NIM**: 20240801085 (NIM Ganjil - Akhiran 085)
- **Kelas**: KH002
- **Paket**: Paket 3 (Set B)

## Aturan NIM Ganjil (085)
1. **AppBar**: Judul diawali `#085 | Campus Lost & Found`.
2. **Layout**: Menampilkan daftar barang menggunakan `GridView` 2 kolom.
3. **Navigasi**: Menggunakan Navigation Drawer (menu samping).
4. **Warna Tema**: Warna Oranye (`Colors.deepOrange`) dengan toggle Dark Mode.
5. **Bahasa**: Default Bahasa Indonesia (`id`) dengan pilihan ke English (`en`).
6. **POST API**: Input nama barang wajib menyertakan `085`.

## Fitur & Halaman
- **Splash Screen**: Halaman awal yang menampilkan identitas NIM dan tombol masuk.
- **Home Screen**: Menampilkan daftar barang hilang/ditemukan dalam format GridView 2 kolom, Navigation Drawer, serta ringkasan status barang.
- **Form Laporan Barang**: Input nama barang (wajib isi NIM 085), deskripsi, pilihan status, serta tombol ambil lokasi LBS. Data dikirim via HTTP POST & disimpan persisten ke `lost_items.json`.
- **Detail & Rekapitulasi**: Menampilkan rincian barang, koordinat LBS, tombol ubah status Hilang/Ditemukan, dan tombol Hapus.

## Library / Package
- `provider` - State management
- `http` - Integrasi REST API
- `path_provider` - Penyimpanan lokal JSON (`lost_items.json`)
- `geolocator` - Lokasi GPS (LBS)
- `flutter_localizations` & `intl` - Fitur multabahasa (ID / EN)

## Cara Menjalankan
```bash
flutter pub get
flutter run
```
