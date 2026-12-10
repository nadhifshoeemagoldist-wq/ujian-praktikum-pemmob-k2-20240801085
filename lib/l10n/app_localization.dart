import 'package:flutter/material.dart';

class AppLocalization {
  final Locale locale;

  AppLocalization(this.locale);

  static AppLocalization of(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization) ??
        AppLocalization(const Locale('id'));
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'id': {
      'appTitle': 'Campus Lost & Found',
      'reportItem': 'Laporkan Barang',
      'delete': 'Hapus',
      'itemName': 'Nama Barang',
      'description': 'Deskripsi Ciri-Ciri',
      'itemStatus': 'Status Barang',
      'lost': 'Hilang',
      'found': 'Ditemukan',
      'location': 'Lokasi LBS',
      'darkMode': 'Mode Gelap',
      'enterItemName': 'Masukkan nama barang (wajib sertakan 085)',
      'enterDescription': 'Masukkan deskripsi atau tempat hilang/ditemukan',
      'summaryTitle': 'Rekapitulasi & Pengaturan',
      'totalLost': 'Total Hilang',
      'totalFound': 'Total Ditemukan',
      'totalItems': 'Total Laporan',
      'studentProfile': 'Profil Mahasiswa',
      'language': 'Bahasa',
      'submit': 'Kirim Laporan',
      'getCoordinates': 'Ambil Koordinat Lokasi',
      'startService': 'Masuk Layanan Lost & Found',
      'appSubtitle': 'Sistem Pelaporan Barang Hilang & Ditemukan Kampus',
    },
    'en': {
      'appTitle': 'Campus Lost & Found',
      'reportItem': 'Report Item',
      'delete': 'Delete',
      'itemName': 'Item Name',
      'description': 'Description',
      'itemStatus': 'Item Status',
      'lost': 'Lost',
      'found': 'Found',
      'location': 'LBS Location',
      'darkMode': 'Dark Mode',
      'enterItemName': 'Enter item name (must include 085)',
      'enterDescription': 'Enter description or lost/found location',
      'summaryTitle': 'Summary & Settings',
      'totalLost': 'Total Lost',
      'totalFound': 'Total Found',
      'totalItems': 'Total Reports',
      'studentProfile': 'Student Profile',
      'language': 'Language',
      'submit': 'Submit Report',
      'getCoordinates': 'Get Coordinates',
      'startService': 'Enter Lost & Found Service',
      'appSubtitle': 'Campus Lost & Found Reporting System',
    },
  };

  String translate(String key) {
    final lang = locale.languageCode;
    return _localizedValues[lang]?[key] ?? _localizedValues['id']?[key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalization> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['id', 'en'].contains(locale.languageCode);

  @override
  Future<AppLocalization> load(Locale locale) async {
    return AppLocalization(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
