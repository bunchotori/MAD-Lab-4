// PART 4: remembers the Light / Dark choice.
// FlutterSecureStorage encrypts the value with a key kept in the
// Android Keystore, so it survives app restarts and is private to this app.
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _key = 'app_theme_mode'; // value: 'dark' or 'light'
  static const _storage = FlutterSecureStorage();

  /// true = dark mode (the default when nothing is saved yet).
  static Future<bool> loadThemeMode() async {
    try {
      return (await _storage.read(key: _key)) != 'light';
    } catch (_) {
      return true; // storage not available (e.g. in tests): use dark
    }
  }

  /// Saves the choice as 'dark' or 'light'.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    try {
      await _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
    } catch (_) {
      // Not saved; the app still works with the current theme.
    }
  }
}
