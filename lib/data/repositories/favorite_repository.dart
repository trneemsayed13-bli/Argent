import '../dao/favorite_dao.dart';
import '../models/favorite_entity.dart';

class FavoriteRepository {
  final FavoriteDao favoriteDao;

  FavoriteRepository(this.favoriteDao);

  Future<List<FavoriteEntity>> getAllFavorites() async {
    return await favoriteDao.getAllFavorites();
  }

  Future<bool> isFavorite(int productId) async {
    return await favoriteDao.isFavorite(productId);
  }

  Future<void> toggleFavorite(FavoriteEntity favorite) async {
    await favoriteDao.toggleFavorite(favorite);
  }

  Future<int> removeFavorite(int productId) async {
    return await favoriteDao.removeFavorite(productId);
  }
}