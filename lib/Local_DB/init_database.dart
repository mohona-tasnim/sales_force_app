// ignore: depend_on_referenced_packages
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class InitLocalDatabase {
  static const _databaseName = "MyDatabase.db";
  static const _databaseVersion = 1;

  // Make this is a singleton class.
  InitLocalDatabase._privateConstructor();
  static final InitLocalDatabase instance =
      InitLocalDatabase._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future _onCreate(Database db, int version) async {
    // Executing All Table  // category TEXT NOT NULL,

    await db.execute('''
      CREATE TABLE IF NOT EXISTS cart_local_table (
        _id INTEGER PRIMARY KEY,
        itemCode TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        originalPrice DOUBLE NOT NULL,
        discountPrice DOUBLE NOT NULL,
        checked INTEGER NOT NULL
      )
      ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS recentSearchLocal_table (
        _id INTEGER PRIMARY KEY,
        item TEXT NOT NULL
      )
      ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS addAddressesLocal_table (
        _id INTEGER PRIMARY KEY,
        addressType TEXT NOT NULL,
        fullName TEXT NOT NULL,
        mobileNumber TEXT NOT NULL,
        fullAddress TEXT NOT NULL
      )
      ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS wishlist_local_table (
        _id INTEGER PRIMARY KEY,
        itemCode TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        originalPrice DOUBLE NOT NULL,
        discountPrice DOUBLE NOT NULL
      )
      ''');
  }
}

/* categoryName TEXT NOT NULL,
        subCategoryName TEXT NOT NULL, */