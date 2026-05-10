import 'package:ecommerce2/model/model_category_product.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBhelper {
  static Database? _database;

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), "ecommerce2.db");
    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }
  static Future<Database> get db async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }
  static Future<void> insertproduct(ModelCategoryProduct model) async {
  final database = await db;
  await database.insert(
    "ecommerce2",
    model.toMap(),
    conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  static Future<List<ModelCategoryProduct>> getproduct() async {
    final database = await db;
    final maps = await database.query("ecommerce2");
    return maps.map((e) => ModelCategoryProduct.fromMap(e)).toList();
  }
  static Future<void> deletProduct(int id) async {
    final database = await db;
    await database.delete(
      "ecommerce2",
      where: "id = ?",
      whereArgs: [id],
    );
  }
  static Future<void> updateProductNumber(int id, int number) async {
    final database = await db;
    await database.update(
      "ecommerce2",
      {"number": number},
      where: "id = ?",
      whereArgs: [id],
    );
  }
  static Future<void> updateTotalPrice(int id, double totalPrice) async {
    final db = await DBhelper.db;
    await db.update(
      "ecommerce2",
      {"totalPrice": totalPrice},
      where: "id = ?",
      whereArgs: [id],
    );
  }
  static Future<void> addToFav(ModelCategoryProduct product) async {
    final db = await DBhelper.db;
    await db.insert(
      "fav",
      product.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  static Future<void> removeFromFav(int id) async {
    final db = await DBhelper.db;
    await db.delete("fav", where: "id = ?", whereArgs: [id]);
  }
  static Future<List<ModelCategoryProduct>> getFavProducts() async {
    final db = await DBhelper.db;
    final maps = await db.query("fav");
    return maps.map((e) => ModelCategoryProduct.fromMap(e)).toList();
  }
  static Future<void> toggleFav(ModelCategoryProduct product) async {
    final db = await DBhelper.db;
    final existing = await db.query(
      "fav",
      where: "id = ?",
      whereArgs: [product.id],
    );
    if (existing.isEmpty) {
      await db.insert("fav", {
        "id": product.id,
        "title": product.title,
        "description": product.description,
        "thumbnail": product.thumbnail,
        "rating": product.rating,
        "price": product.price,
      });
    } else {
      await db.delete("fav", where: "id = ?", whereArgs: [product.id]);
    }
  }
  static Future<void> saveAllPrice(double total) async {
    final db = await DBhelper.db;
    await db.insert('cart_total', {
      'id': 1,
      'total': total,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
  static Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ecommerce2(
        id INTEGER PRIMARY KEY,
        title TEXT,
        description TEXT,
        thumbnail TEXT,
        rating REAL,
        price REAL,
        number INTEGER,
        totalPrice REAL
      )
    ''');
    await db.execute('''
    CREATE TABLE fav(
      id INTEGER PRIMARY KEY,
      title TEXT,
      description TEXT,
      thumbnail TEXT,
      rating REAL,
      price REAL
    )
  ''');
    await db.execute('''
  CREATE TABLE cart_total(
    id INTEGER PRIMARY KEY,
    total REAL
  )
''');
  }
}