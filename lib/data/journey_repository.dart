import '../models/journey.dart';
import 'app_database.dart';

/// Create, read, update and delete for the `journeys` table.
class JourneyRepository {
  final AppDatabase _appDb;

  JourneyRepository([AppDatabase? appDb]) : _appDb = appDb ?? AppDatabase.instance;

  Future<List<Journey>> getAll() async {
    final db = await _appDb.database;
    final rows = await db.query('journeys', orderBy: 'travel_date DESC, id DESC');
    return rows.map(Journey.fromMap).toList();
  }

  Future<int> insert(Journey journey) async {
    final db = await _appDb.database;
    return db.insert('journeys', journey.toMap()..remove('id'));
  }

  Future<void> update(Journey journey) async {
    final db = await _appDb.database;
    await db.update('journeys', journey.toMap(), where: 'id = ?', whereArgs: [journey.id]);
  }

  Future<void> delete(int id) async {
    final db = await _appDb.database;
    await db.delete('journeys', where: 'id = ?', whereArgs: [id]);
  }
}
