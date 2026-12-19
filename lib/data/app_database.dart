import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Opens the local SQLite database and creates the tables the first time.
/// This is the only file that knows about SQL table creation.
class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  static const _fileName = 'aerodiary.db';
  static const _version = 1;

  Database? _db;

  Future<Database> get database async {
    return _db ??= await openDatabase(
      join(await getDatabasesPath(), _fileName),
      version: _version,
      onCreate: _createTables,
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE journeys (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        from_code TEXT NOT NULL,
        to_code TEXT NOT NULL,
        travel_date TEXT NOT NULL,
        airline TEXT NOT NULL,
        flight_no TEXT,
        distance_km INTEGER NOT NULL,
        duration_min INTEGER NOT NULL,
        seat INTEGER NOT NULL,
        crew INTEGER NOT NULL,
        comfort INTEGER NOT NULL,
        clean INTEGER NOT NULL,
        queues INTEGER NOT NULL,
        wifi INTEGER NOT NULL,
        food INTEGER NOT NULL,
        meal TEXT,
        price INTEGER,
        photo BLOB,
        created_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE wishlist (
        airport_code TEXT PRIMARY KEY,
        added_at TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');
  }
}
