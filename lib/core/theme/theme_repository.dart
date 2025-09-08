import 'package:gdg_ica/core/storage/shared_prefs_adapter.dart';

class ThemeRepository {
  static const String _key = 'isDarkTheme';

  Future<void> saveTheme(bool isDark) async {
    final prefs =  SharedPrefsAdapter();
    await prefs.setKeyValue(_key, isDark);
  }

  Future<bool> loadTheme() async {
    final prefs =  SharedPrefsAdapter();
    return await prefs.getValue<bool>(_key) ?? true ; 
  }
}
