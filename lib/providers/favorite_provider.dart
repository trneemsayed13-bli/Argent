import 'package:flutter/foundation.dart';
import '../data/repositories/favorite_repository.dart';
import '../data/models/favorite_entity.dart';

class FavoriteProvider extends ChangeNotifier {
  final FavoriteRepository repository;
  List<FavoriteEntity> _favorites = [];
  bool _isLoading = false;
  String _error = '';

  FavoriteProvider(this.repository);

  List<FavoriteEntity> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get error => _error;
  int get favoritesCount => _favorites.length;

  Future<void> loadFavorites() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _favorites = await repository.getAllFavorites();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> isFavorite(int productId) async {
    return await repository.isFavorite(productId);
  }

  Future<void> toggleFavorite(FavoriteEntity favorite) async {
    try {
      await repository.toggleFavorite(favorite);
      await loadFavorites();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> removeFavorite(int productId) async {
    try {
      await repository.removeFavorite(productId);
      await loadFavorites();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}