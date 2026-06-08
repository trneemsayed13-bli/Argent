import 'package:sqflite/sqflite.dart';
import '../models/order_entity.dart';

class OrderDao {
  final Database db;

  OrderDao(this.db);

  // إضافة طلب جديد
  Future<int> insertOrder(OrderEntity order) async {
    return await db.insert('orders', order.toMap());
  }

  // جلب جميع الطلبات
  Future<List<OrderEntity>> getAllOrders() async {
    final List<Map<String, dynamic>> maps = await db.query(
      'orders',
      orderBy: 'date DESC',
    );
    return List.generate(maps.length, (i) {
      return OrderEntity.fromMap(maps[i]);
    });
  }

  // تحديث حالة الطلب
  Future<int> updateOrderStatus(int id, String status) async {
    return await db.update(
      'orders',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // حذف طلب
  Future<int> deleteOrder(int id) async {
    return await db.delete(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // جلب طلب بالـ ID
  Future<OrderEntity?> getOrderById(int id) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'orders',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return OrderEntity.fromMap(maps.first);
    }
    return null;
  }
}