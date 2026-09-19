import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../../features/shop/models/product_model.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'favourites.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE favourites(id INTEGER PRIMARY KEY, name TEXT, category TEXT, price REAL, imageUrl TEXT)',
        );
      },
    );
  }

  Future<void> insertFavourite(ProductModel product) async {
    final db = await database;
    await db.insert(
      'favourites',
      product.toJson(), // Assuming ProductModel has a `toJson` method
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ProductModel>> getFavourites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('favourites');

    return List.generate(maps.length, (i) {
      return ProductModel.fromJson(maps[i]); // Assuming ProductModel has a `fromJson` method
    });
  }

  Future<void> removeFavourite(int id) async {
    final db = await database;
    await db.delete('favourites', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearFavourites() async {
    final db = await database;
    await db.delete('favourites');
  }
}
