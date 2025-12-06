import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductDetailViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  Product? _product;
  bool _isLoading = false;
  String _errorMessage = '';

  Product? get product => _product;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> fetchProductById(int id) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _product = await _apiService.getProductById(id);
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
      _product = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}