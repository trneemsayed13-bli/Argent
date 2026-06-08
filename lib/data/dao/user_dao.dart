import 'package:sqflite/sqflite.dart';
import '../models/user_entity.dart';  // ✅ هذا السطر يستورد الكلاس من الملف الصحيح

class UserDao {
  final Database db;

  UserDao(this.db);

  Future<int> insertUser(UserEntity user) async {
    return await db.insert('users', user.toMap());
  }

  Future<UserEntity?> getUserByEmail(String email) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (maps.isNotEmpty) {
      return UserEntity.fromMap(maps.first);
    }
    return null;
  }

  Future<int> updateUser(UserEntity user) async {
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<UserEntity?> loginUser(String email, String password) async {
    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) {
      return UserEntity.fromMap(maps.first);
    }
    return null;
  }

  Future<List<UserEntity>> getAllUsers() async {
    final List<Map<String, dynamic>> maps = await db.query('users');
    return List.generate(maps.length, (i) {
      return UserEntity.fromMap(maps[i]);
    });
  }
}