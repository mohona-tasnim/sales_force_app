import 'package:sqflite/sqflite.dart';

import 'init_database.dart';

class WishListLocalDB {
  static const table = 'wishlist_local_table';

  static const uid = '_id';
  static const itemCode = 'itemCode';
  static const title = 'title';
  // static const categoryName = 'category_name';
  // static const subCategoryName = 'sub_category_name';
  static const description = 'description';
  static const imageUrl = 'imageUrl';
  static const originalPrice = 'originalPrice';
  static const discountPrice = 'discountPrice';
  
  WishListLocalDB._privateConstructor();
  static final WishListLocalDB instance = WishListLocalDB._privateConstructor();

  Future<Database> get _db async => await InitLocalDatabase.instance.database;

  // SQL code to create the database table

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

  Future<int> deleteAll() async {
    Database db = await _db;
    return await db.delete(table);
  }
}
