import 'package:flutter/material.dart';
import '../models/destination_model.dart';
import '../db/database_helper.dart';
import '../services/api_service.dart';

class DestinationProvider with ChangeNotifier {
  List<Destination> _destinations = [];
  bool _isLoading = false;
  
  // State untuk Tab Kategori
  String _selectedCategory = 'Semua';
  
  // State untuk Opsi Sortir (Filter Button)
  String _sortOption = 'Default'; // Default, Termurah, Termahal, Rating Tertinggi

  List<Destination> get destinations => _destinations;
  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;
  String get sortOption => _sortOption;

  // Fungsi Ganti Kategori Tab
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Fungsi Ganti Sortir
  void setSortOption(String option) {
    _sortOption = option;
    notifyListeners();
  }

  // LOGIKA UTAMA: Filter Search + Kategori + Sortir
  List<Destination> getFilteredDestinations(String query) {
    List<Destination> filtered = _destinations;

    // 1. Filter Tab Kategori
    if (_selectedCategory != 'Semua') {
      filtered = filtered.where((e) => e.category == _selectedCategory).toList();
    }

    // 2. Filter Search Query
    if (query.isNotEmpty) {
      filtered = filtered.where((element) => 
        element.name.toLowerCase().contains(query.toLowerCase()) || 
        element.location.toLowerCase().contains(query.toLowerCase())
      ).toList();
    }

    // 3. Sorting (Tombol Filter di Search Bar)
    switch (_sortOption) {
      case 'Termurah':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Termahal':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Rating Tertinggi':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return filtered;
  }

  Future<void> loadDestinations() async {
    _isLoading = true;
    notifyListeners();

    try {
      _destinations = await DatabaseHelper.instance.readAllDestinations();

      if (_destinations.isEmpty) {
        final apiData = await ApiService().fetchDestinations();
        for (var item in apiData) {
          await DatabaseHelper.instance.create(item);
        }
        _destinations = await DatabaseHelper.instance.readAllDestinations();
      }
    } catch (e) {
      debugPrint("Error loading data: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addDestination(Destination dest) async {
    await DatabaseHelper.instance.create(dest);
    await loadDestinations();
  }

  Future<void> updateDestination(Destination dest) async {
    await DatabaseHelper.instance.update(dest);
    await loadDestinations();
  }

  Future<void> deleteDestination(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadDestinations();
  }
}