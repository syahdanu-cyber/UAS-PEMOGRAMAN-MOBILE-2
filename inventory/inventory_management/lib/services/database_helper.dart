import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/item.dart';
import '../models/transaction.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'inventory.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        stock INTEGER,
        createdAt TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE transactions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        itemId INTEGER,
        type TEXT,
        quantity INTEGER,
        date TEXT,
        FOREIGN KEY (itemId) REFERENCES items (id)
      )
    ''');
  }

  Future<List<Item>> getItems() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('items');
    return List.generate(maps.length, (i) => Item.fromMap(maps[i]));
  }

  Future<void> insertItem(Item item) async {
    Database db = await database;
    await db.insert('items', item.toMap());
  }

  Future<void> updateItem(Item item) async {
    Database db = await database;
    await db.update('items', item.toMap(), where: 'id = ?', whereArgs: [item.id]);
  }

  Future<void> deleteItem(int id) async {
    Database db = await database;
    await db.delete('items', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Transaction>> getTransactions(int itemId) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('transactions', where: 'itemId = ?', whereArgs: [itemId]);
    return List.generate(maps.length, (i) => Transaction.fromMap(maps[i]));
  }

  Future<void> insertTransaction(Transaction transaction) async {
    Database db = await database;
    await db.insert('transactions', transaction.toMap());
  }
}