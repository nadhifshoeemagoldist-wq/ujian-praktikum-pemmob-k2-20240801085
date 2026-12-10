import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/lost_item.dart';

class StorageService {
  static const String _fileName = 'lost_items.json';

  Future<File> _getLocalFile() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$_fileName');
  }

  // Save list of items to local JSON
  Future<void> saveItemsList(List<LostItem> items) async {
    try {
      final file = await _getLocalFile();
      final String jsonString = jsonEncode(items.map((item) => item.toJson()).toList());
      await file.writeAsString(jsonString);
    } catch (e) {
      // Handle or log error
    }
  }

  // Load list of items from local JSON
  Future<List<LostItem>> loadItemsList() async {
    try {
      final file = await _getLocalFile();
      if (!await file.exists()) {
        return [];
      }
      final String jsonString = await file.readAsString();
      if (jsonString.isEmpty) return [];

      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => LostItem.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }
}
