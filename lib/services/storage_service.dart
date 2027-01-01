import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static List<String> getFavorites() {
    return _prefs?.getStringList('favorites') ?? [];
  }

  static Future<void> saveFavorites(List<String> favs) async {
    await _prefs?.setStringList('favorites', favs);
  }

  static List<String> getUnlocked() {
    return _prefs?.getStringList('unlocked') ?? [];
  }

  static Future<void> saveUnlocked(List<String> unlocked) async {
    await _prefs?.setStringList('unlocked', unlocked);
  }

  static String getLanguage() {
    return _prefs?.getString('language') ?? 'fa';
  }

  static Future<void> saveLanguage(String lang) async {
    await _prefs?.setString('language', lang);
  }
}
