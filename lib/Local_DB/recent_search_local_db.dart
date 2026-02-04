import 'package:sqflite/sqflite.dart';

import 'init_database.dart';

class RecentSearchLocalDB {
  static const table = 'recentSearchLocal_table';

  static const uid = '_id';
  static const item = 'item';

  RecentSearchLocalDB._privateConstructor();
  static final RecentSearchLocalDB instance = RecentSearchLocalDB._privateConstructor();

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

  Future<int> deleteAll() async {
    Database db = await _db;
    return await db.delete(table);
  }
}
