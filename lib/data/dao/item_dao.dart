import 'package:sqflite/sqflite.dart';
import '../models/silver_item.dart';

class ItemDao {
  final Database db;

  ItemDao(this.db);

  // إضافة منتج جديد
  Future<int> insertItem(SilverItem item) async {
    return await db.insert('silver_items', item.toMap());
  }

  // جلب جميع المنتجات
  Future<List<SilverItem>> getAllItems() async {
    final List<Map<String, dynamic>> maps = await db.query('silver_items');
    return List.generate(maps.length, (i) {
      return SilverItem.fromMap(maps[i]);
    });
  }

  // تحديث منتج
  Future<int> updateItem(SilverItem item) async {
    return await db.update(
      'silver_items',
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  // حذف منتج
  Future<int> deleteItem(int id) async {
    return await db.delete(
      'silver_items',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // البحث عن منتج بالـ ID
  Future<SilverItem?> getItemById(int id) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'silver_items',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return SilverItem.fromMap(maps.first);
    }
    return null;
  }

  // البحث في المنتجات
  Future<List<SilverItem>> searchItems(String query) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'silver_items',
      where: 'name LIKE ? OR category LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );
    return List.generate(maps.length, (i) {
      return SilverItem.fromMap(maps[i]);
    });
  }

  // البحث حسب الفئة
  Future<List<SilverItem>> getItemsByCategory(String category) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'silver_items',
      where: 'category = ?',
      whereArgs: [category],
    );
    return List.generate(maps.length, (i) {
      return SilverItem.fromMap(maps[i]);
    });
  }
}