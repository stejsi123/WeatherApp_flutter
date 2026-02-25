import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A tiny global state holder.
///
/// The project currently navigates via named routes without any state mgmt.
/// This keeps the existing UI intact while allowing:
/// - reading GPS at app start
/// - switching language (EN/MK)
class AppState {
  AppState._();

  static final AppState instance = AppState._();

  /// Current GPS position (if permission granted).
  final ValueNotifier<Position?> position = ValueNotifier<Position?>(null);

  /// Current app locale.
  final ValueNotifier<Locale> locale = ValueNotifier<Locale>(const Locale('en'));

  static const _prefsKeyLocale = 'app_locale';

  Future<void> loadPersisted() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_prefsKeyLocale);
    if (code == 'mk') {
      locale.value = const Locale('mk');
    }
  }

  Future<void> setLocale(Locale newLocale) async {
    locale.value = newLocale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKeyLocale, newLocale.languageCode);
  }
}
