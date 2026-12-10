import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum/models/lost_item.dart';

void main() {
  group('Unit Test Paket 3 (Set B) - NIM Ganjil 085', () {
    // 1. Unit Test Model (LostItem.fromJson)
    test('1. Unit Test Model: LostItem.fromJson mengonversi data JSON endpoint /comments', () {
      final jsonApi = {
        'id': 1,
        'name': 'KTM Hilang di Perpustakaan - 085',
        'body': 'Ditemukan KTM atas nama Budi Santoso tertinggal di meja 4',
      };

      final item = LostItem.fromJson(jsonApi);

      expect(item.id, equals(1));
      expect(item.itemName, equals('KTM Hilang di Perpustakaan - 085'));
      expect(item.description, equals('Ditemukan KTM atas nama Budi Santoso tertinggal di meja 4'));
      expect(item.isFound, isFalse); // Default initial status
      expect(item.latitude, equals(0.0));
      expect(item.longitude, equals(0.0));
    });

    // 2. Unit Test Filter & Hitung Status Barang
    test('2. Unit Test Filter Status: Menghitung jumlah barang Hilang vs Ditemukan', () {
      final listItems = [
        LostItem(id: 1, itemName: 'KTM - 085', description: 'Hilang', isFound: false, latitude: 0.0, longitude: 0.0),
        LostItem(id: 2, itemName: 'Flashdisk - 085', description: 'Ditemukan', isFound: true, latitude: 0.0, longitude: 0.0),
        LostItem(id: 3, itemName: 'Kunci Motor - 085', description: 'Hilang', isFound: false, latitude: 0.0, longitude: 0.0),
        LostItem(id: 4, itemName: 'Tumbler - 085', description: 'Ditemukan', isFound: true, latitude: 0.0, longitude: 0.0),
        LostItem(id: 5, itemName: 'Jaket - 085', description: 'Hilang', isFound: false, latitude: 0.0, longitude: 0.0),
      ];

      final totalLost = listItems.where((item) => !item.isFound).length;
      final totalFound = listItems.where((item) => item.isFound).length;

      expect(totalLost, equals(3));
      expect(totalFound, equals(2));
      expect(listItems.length, equals(5));
    });
  });
}
