import 'package:flutter/foundation.dart';

import '../data/journey_repository.dart';
import '../data/settings_repository.dart';
import '../data/wishlist_repository.dart';
import '../models/app_settings.dart';
import '../models/journey.dart';
import '../models/wishlist_item.dart';

/// Keeps the data the screens show, and talks to the repositories.
/// Screens never touch the database directly; they call these methods and
/// rebuild when [notifyListeners] runs.
class AppState extends ChangeNotifier {
  final JourneyRepository _journeys = JourneyRepository();
  final WishlistRepository _wishlist = WishlistRepository();
  final SettingsRepository _settings = SettingsRepository();

  List<Journey> journeys = [];
  List<WishlistItem> wishlist = [];
  AppSettings settings = const AppSettings();

  Future<void> load() async {
    journeys = await _journeys.getAll();
    wishlist = await _wishlist.getAll();
    settings = await _settings.load();
    notifyListeners();
  }

  Journey? journeyById(int id) {
    for (final j in journeys) {
      if (j.id == id) return j;
    }
    return null;
  }

  Future<void> addJourney(Journey j) async {
    await _journeys.insert(j);
    journeys = await _journeys.getAll();
    notifyListeners();
  }

  Future<void> updateJourney(Journey j) async {
    await _journeys.update(j);
    journeys = await _journeys.getAll();
    notifyListeners();
  }

  Future<void> deleteJourney(int id) async {
    await _journeys.delete(id);
    journeys = await _journeys.getAll();
    notifyListeners();
  }

  bool inWishlist(String code) => wishlist.any((w) => w.airportCode == code);

  Future<void> toggleWishlist(String code) async {
    if (inWishlist(code)) {
      await _wishlist.remove(code);
    } else {
      await _wishlist.add(code);
    }
    wishlist = await _wishlist.getAll();
    notifyListeners();
  }

  Future<void> saveSettings(AppSettings s) async {
    await _settings.save(s);
    settings = s;
    notifyListeners();
  }
}

/// One shared instance for the whole app.
final AppState appState = AppState();
