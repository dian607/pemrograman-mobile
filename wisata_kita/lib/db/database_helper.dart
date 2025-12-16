import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/destination_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('wisata_v2.db'); // Ganti nama DB biar fresh
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Versi naik jadi 2
    return await openDatabase(path, version: 2, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
    CREATE TABLE destinations (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      description TEXT NOT NULL,
      location TEXT NOT NULL,
      imageUrl TEXT NOT NULL,
      rating REAL NOT NULL,
      price REAL NOT NULL,
      category TEXT NOT NULL
    )
    ''');
  }

  Future<int> create(Destination destination) async {
    final db = await instance.database;
    return await db.insert('destinations', destination.toMap());
  }

  Future<List<Destination>> readAllDestinations() async {
    final db = await instance.database;
    final result = await db.query('destinations', orderBy: 'id DESC');
    return result.map((json) => Destination.fromMap(json)).toList();
  }

  Future<int> update(Destination destination) async {
    final db = await instance.database;
    return db.update(
      'destinations',
      destination.toMap(),
      where: 'id = ?',
      whereArgs: [destination.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'destinations',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}