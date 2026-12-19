import 'package:sqflite/sqflite.dart';

import '../models/wishlist_item.dart';
import 'app_database.dart';

/// Add, list and remove for the `wishlist` table.
class WishlistRepository {
  final AppDatabase _appDb;

  WishlistRepository([AppDatabase? appDb]) : _appDb = appDb ?? AppDatabase.instance;

  Future<List<WishlistItem>> getAll() async {
    final db = await _appDb.database;
    final rows = await db.query('wishlist', orderBy: 'added_at DESC');
    return rows.map(WishlistItem.fromMap).toList();
  }

  Future<void> add(String airportCode) async {
    final db = await _appDb.database;
    await db.insert(
      'wishlist',
      WishlistItem(airportCode: airportCode, addedAt: DateTime.now()).toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  Future<void> remove(String airportCode) async {
    final db = await _appDb.database;
    await db.delete('wishlist', where: 'airport_code = ?', whereArgs: [airportCode]);
  }
}
