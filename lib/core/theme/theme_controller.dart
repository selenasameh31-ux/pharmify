import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  static const _key = 'theme_mode_v1';

  ThemeMode mode = ThemeMode.system;
  SharedPreferences? _prefs;

  void load(SharedPreferences prefs) {
    _prefs = prefs;
    switch (prefs.getString(_key)) {
      case 'dark':
        mode = ThemeMode.dark;
      case 'light':
        mode = ThemeMode.light;
      default:
        mode = ThemeMode.system;
    }
  }

  void toggle(bool isDarkNow) {
    mode = isDarkNow ? ThemeMode.light : ThemeMode.dark;
    _prefs?.setString(_key, isDarkNow ? 'light' : 'dark');
    notifyListeners();
  }
}

final themeController = ThemeController();
