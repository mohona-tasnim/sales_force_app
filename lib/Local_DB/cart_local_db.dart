import 'package:sqflite/sqflite.dart';

import 'init_database.dart';

class AddToCartLocalDB {
  static const table = 'cart_local_table';

  static const uid = '_id';
  static const itemCode = 'itemCode';
  static const title = 'title';
  // static const categoryName = 'category_name';
  static const description = 'description';
  static const imageUrl = 'imageUrl';
  static const quantity = 'quantity';
  static const originalPrice = 'originalPrice';
  static const discountPrice = 'discountPrice';
  static const checked = 'checked';

  AddToCartLocalDB._privateConstructor();
  static final AddToCartLocalDB instance =
      AddToCartLocalDB._privateConstructor();

  Future<Database> get _db async => await InitLocalDatabase.instance.database;

  Future<int> insert(Map<String, dynamic> row) async {
    Database db = await _db;
    return await db.insert(table, row);
  }

  Future<List<Map<String, dynamic>>> queryAllRows() async {
    Database db = await _db;
    return await db.query(table);
  }

  Future<int> deleteOneRow(int id) async {
    Database db = await _db;
    return await db.delete(table, where: '_id = ?', whereArgs: [id]);
  }

  Future<int> deleteRowsWithItemCode(String itemCode) async {
    Database db = await _db;
    return await db.delete(table, where: 'itemCode = ?', whereArgs: [itemCode]);
  }

  Future<int> deleteAll() async {
    Database db = await _db;
    return await db.delete(table);
  }
}

/* class AddToCartLocalDB {
  static const _databaseName = "MyDatabase.db";
  static const _databaseVersion = 1;
  static const table = 'cart_local_table';

  static const uid = '_id';
  static const id = 'id';
  static const title = 'title';
  static const category_name = 'category_name';
  static const description = 'description';
  static const image_url = 'image_url';
  static const quantity = 'quantity';
  static const original_price = 'original_price';
  static const discount_price = 'discount_price';
  static const checked = 'checked';


  AddToCartLocalDB._privateConstructor();
  static final AddToCartLocalDB instance = AddToCartLocalDB._privateConstructor();

  static Database? _db;

  // this opens the database (and creates it if it doesn't exist)
  /* Future<void> init() async {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, _databaseName);
    _db = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  } */ 

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDatabase();
    return _db!;
  }

  _initDatabase() async {
    String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  // SQL code to create the database table
  Future _onCreate(Database db, int version) async {
    await db.execute('''
          CREATE TABLE $table (
            $uid INTEGER PRIMARY KEY,
            $id TEXT NOT NULL,
            $title TEXT NOT NULL,
            $category_name TEXT NOT NULL,
            $description TEXT NOT NULL,
            $image_url TEXT NOT NULL,
            $quantity INTEGER NOT NULL,
            $original_price DOUBLE NOT NULL,
            $discount_price DOUBLE NOT NULL,
            $checked INTEGER NOT NULL
          )
          ''');
  }

  // Inserts a row in the database where each key in the Map is a column name
  // and the value is the column value. The return value is the id of the
  // inserted row.
  Future<int> insert(Map<String, dynamic> row) async {
    Database db = await instance.database;
    return await db.insert(table, row);
  }

  // All of the rows are returned as a list of maps, where each map is
  // a key-value list of columns.
  Future<List<Map<String, dynamic>>> queryAllRows() async {
    Database db = await instance.database;
    return await db.query(table);
  }

  // All of the methods (insert, query, update, delete) can also be done using
  // raw SQL commands. This method uses a raw query to give the row count.
  Future<int> queryRowCount() async {
    final results = await _db!.rawQuery('SELECT COUNT(*) FROM $table');
    return Sqflite.firstIntValue(results) ?? 0;
  }

  // We are assuming here that the id column in the map is set. The other
  // column values will be used to update the row.
  Future<int> update(Map<String, dynamic> row) async {
    int id = row[uid];
    return await _db!.update(
      table,
      row,
      where: '$uid = ?',
      whereArgs: [id],
    );
  }

  // Deletes the row specified by the id. The number of affected rows is
  // returned. This should be 1 as long as the row exists.
  Future<int> deleteOneRow(int id) async {
    Database db = await instance.database;
    //return await db.delete(table, where: null);
    return await db.delete(table, where: '$uid = ?', whereArgs: [id]);
  }

  Future<int> deleteall(int id) async {
    Database db = await instance.database;
    return await db.delete(table, where: null);
    //return await db.delete(table, where: '$uid = ?', whereArgs: [id]);
  }
} */
