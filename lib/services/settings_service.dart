import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String keySound = 'sound';
  static const String keyHighScore = 'highScore';
  static const String keyAutoSave = 'autoSave';
  static const String keyVolume = 'volume';

  static Future<void> saveSettings({
    required bool sound,
    required int highScore,
    required bool autoSave,
    required double volume,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(keySound, sound);
    await prefs.setInt(keyHighScore, highScore);
    await prefs.setBool(keyAutoSave, autoSave);
    await prefs.setDouble(keyVolume, volume);
  }

  static Future<Map<String, dynamic>> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      'sound': prefs.getBool(keySound) ?? false,
      'highScore': prefs.getInt(keyHighScore) ?? 3500,
      'autoSave': prefs.getBool(keyAutoSave) ?? false,
      'volume': prefs.getDouble(keyVolume) ?? 0.5,
    };
  }
}