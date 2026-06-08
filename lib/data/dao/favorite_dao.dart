import 'package:sqflite/sqflite.dart';
import '../models/favorite_entity.dart';

class FavoriteDao {
  final Database db;

  FavoriteDao(this.db);

  // إضافة للمفضلة
  Future<int> addFavorite(FavoriteEntity favorite) async {
    return await db.insert('favorites', favorite.toMap());
  }

  // جلب جميع المفضلة
  Future<List<FavoriteEntity>> getAllFavorites() async {
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      orderBy: 'addedDate DESC',
    );
    return List.generate(maps.length, (i) {
      return FavoriteEntity.fromMap(maps[i]);
    });
  }

  // التحقق إذا كان المنتج في المفضلة
  Future<bool> isFavorite(int productId) async {
    final maps = await db.query(
      'favorites',
      where: 'productId = ?',
      whereArgs: [productId],
    );
    return maps.isNotEmpty;
  }

  // حذف من المفضلة
  Future<int> removeFavorite(int productId) async {
    return await db.delete(
      'favorites',
      where: 'productId = ?',
      whereArgs: [productId],
    );
  }

  // تبديل حالة المفضلة
  Future<void> toggleFavorite(FavoriteEntity favorite) async {
    final isFav = await isFavorite(favorite.productId);
    if (isFav) {
      await removeFavorite(favorite.productId);
    } else {
      await addFavorite(favorite);
    }
  }
}