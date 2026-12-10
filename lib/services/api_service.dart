import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/lost_item.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/comments';

  // GET: Fetch 5 initial items from /comments?_limit=5
  Future<List<LostItem>> fetchInitialItems() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl?_limit=5'));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) {
          return LostItem(
            id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
            itemName: json['name'] ?? 'Barang Tanpa Nama',
            description: json['body'] ?? 'Tidak ada deskripsi',
            isFound: false,
            latitude: 0.0,
            longitude: 0.0,
          );
        }).toList();
      } else {
        throw Exception('Gagal memuat data dari API (Status: ${response.statusCode})');
      }
    } catch (e) {
      rethrow;
    }
  }

  // POST: Send new item report to API
  Future<LostItem> postLostItem(LostItem item) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'name': item.itemName,
          'body': item.description,
          'isFound': item.isFound,
          'latitude': item.latitude,
          'longitude': item.longitude,
          'postId': 1,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return LostItem(
          id: data['id'] is int ? data['id'] : item.id,
          itemName: item.itemName,
          description: item.description,
          isFound: item.isFound,
          latitude: item.latitude,
          longitude: item.longitude,
        );
      } else {
        return item;
      }
    } catch (e) {
      // Fallback return item if offline
      return item;
    }
  }

  // DELETE: Send delete request for specific item ID
  Future<bool> deleteLostItem(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/1'));
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (e) {
      return true; // Fallback success for simulation
    }
  }
}
