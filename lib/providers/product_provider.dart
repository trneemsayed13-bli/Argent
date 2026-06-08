import 'package:flutter/foundation.dart';
import '../data/repositories/item_repository.dart';
import '../data/models/silver_item.dart';

class ProductProvider extends ChangeNotifier {
  final ItemRepository repository;
  List<SilverItem> _products = [];
  bool _isLoading = false;
  String _error = '';

  ProductProvider(this.repository);

  List<SilverItem> get products => _products;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadProducts() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _products = await repository.getAllItems();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(SilverItem product) async {
    try {
      await repository.addItem(product);
      await loadProducts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updateProduct(SilverItem product) async {
    try {
      await repository.updateItem(product);
      await loadProducts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await repository.deleteItem(id);
      await loadProducts();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> searchProducts(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await repository.searchItems(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<SilverItem> getProductsByCategory(String category) {
    return _products.where((p) => p.category == category).toList();
  }
}