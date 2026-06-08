import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('argent.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,  // ✅ تحديث الإصدار
      onCreate: _createDB,
      onUpgrade: _upgradeDB,  // ✅ إضافة ترقية
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE silver_items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT,
        price REAL NOT NULL,
        imageUrl TEXT,
        category TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        phone TEXT,
        address TEXT,
        password TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        itemsDescription TEXT NOT NULL,
        totalAmount REAL NOT NULL,
        status TEXT,
        date TEXT
      )
    ''');

    // ✅ جدول جديد للمفضلة
    await db.execute('''
      CREATE TABLE favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        productId INTEGER NOT NULL,
        productName TEXT NOT NULL,
        productImage TEXT,
        productPrice REAL NOT NULL,
        addedDate TEXT
      )
    ''');
  }

  // ✅ ترقية قاعدة البيانات (للحفاظ على البيانات القديمة)
  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE favorites (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          productId INTEGER NOT NULL,
          productName TEXT NOT NULL,
          productImage TEXT,
          productPrice REAL NOT NULL,
          addedDate TEXT
        )
      ''');
    }
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}