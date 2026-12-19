import 'package:sqflite/sqflite.dart';

import '../models/app_settings.dart';
import 'app_database.dart';

/// Reads and saves the user's settings in the `settings` table.
class SettingsRepository {
  final AppDatabase _appDb;

  SettingsRepository([AppDatabase? appDb]) : _appDb = appDb ?? AppDatabase.instance;

  Future<AppSettings> load() async {
    final db = await _appDb.database;
    final rows = await db.query('settings');
    final values = {for (final r in rows) r['key'] as String: r['value'] as String};
    const defaults = AppSettings();
    return AppSettings(
      homeAirport: values['home_airport'] ?? defaults.homeAirport,
      unit: values['unit'] ?? defaults.unit,
      speedKmh: int.tryParse(values['speed_kmh'] ?? '') ?? defaults.speedKmh,
      showPrice: (values['show_price'] ?? 'true') == 'true',
    );
  }

  Future<void> save(AppSettings s) async {
    final db = await _appDb.database;
    final batch = db.batch();
    final values = {
      'home_airport': s.homeAirport,
      'unit': s.unit,
      'speed_kmh': s.speedKmh.toString(),
      'show_price': s.showPrice.toString(),
    };
    values.forEach((key, value) {
      batch.insert('settings', {'key': key, 'value': value},
          conflictAlgorithm: ConflictAlgorithm.replace);
    });
    await batch.commit(noResult: true);
  }
}
