import 'package:flutter/material.dart';
import '../models/lost_item.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class LostItemProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<LostItem> _items = [];
  bool _isLoading = false;
  bool _isDarkMode = false;
  Locale _currentLocale = const Locale('id'); // Bahasa awal: Indonesia (NIM Ganjil)

  List<LostItem> get items => _items;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  Locale get currentLocale => _currentLocale;

  int get totalLostCount => _items.where((item) => !item.isFound).length;
  int get totalFoundCount => _items.where((item) => item.isFound).length;
  int get totalItemsCount => _items.length;

  LostItemProvider() {
    initData();
  }

  Future<void> initData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // 1. Try to load from local storage JSON
      List<LostItem> localItems = await _storageService.loadItemsList();
      if (localItems.isNotEmpty) {
        _items = localItems;
      } else {
        // 2. If empty, fetch 5 initial items from REST API
        List<LostItem> apiItems = await _apiService.fetchInitialItems();
        _items = apiItems;
        await _storageService.saveItemsList(_items);
      }
    } catch (e) {
      _items = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setLocale(Locale locale) {
    _currentLocale = locale;
    notifyListeners();
  }

  Future<void> addItem(LostItem item) async {
    _isLoading = true;
    notifyListeners();

    // Send POST to API
    LostItem createdItem = await _apiService.postLostItem(item);
    _items.insert(0, createdItem);

    // Save persistenly to local JSON
    await _storageService.saveItemsList(_items);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleStatus(int id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) {
      final updatedItem = _items[index].copyWith(isFound: !_items[index].isFound);
      _items[index] = updatedItem;
      await _storageService.saveItemsList(_items);
      notifyListeners();
    }
  }

  Future<void> deleteItem(int id) async {
    _items.removeWhere((item) => item.id == id);
    await _storageService.saveItemsList(_items);
    await _apiService.deleteLostItem(id);
    notifyListeners();
  }
}
