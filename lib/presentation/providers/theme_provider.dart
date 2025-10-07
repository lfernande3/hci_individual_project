import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

/// Theme state provider
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _isLoading = false;

  ThemeMode get themeMode => _themeMode;
  bool get isLoading => _isLoading;
  
  /// Check if dark mode is active
  bool isDarkMode(BuildContext context) {
    switch (_themeMode) {
      case ThemeMode.dark:
        return true;
      case ThemeMode.light:
        return false;
      case ThemeMode.system:
        return MediaQuery.of(context).platformBrightness == Brightness.dark;
    }
  }

  /// Initialize theme from storage
  Future<void> initialize() async {
    _setLoading(true);
    
    try {
      // In a real app, this would load from local storage
      // For now, just use system default
      _themeMode = ThemeMode.system;
    } catch (e) {
      // Handle error silently, fallback to system theme
      _themeMode = ThemeMode.system;
    }
    
    _setLoading(false);
  }

  /// Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
      
      // In a real app, this would save to local storage
      await _saveThemeMode(mode);
    }
  }

  /// Toggle between light and dark mode
  Future<void> toggleTheme() async {
    final newMode = _themeMode == ThemeMode.dark 
        ? ThemeMode.light 
        : ThemeMode.dark;
    await setThemeMode(newMode);
  }

  /// Set to system theme
  Future<void> setSystemTheme() async {
    await setThemeMode(ThemeMode.system);
  }

  /// Set to light theme
  Future<void> setLightTheme() async {
    await setThemeMode(ThemeMode.light);
  }

  /// Set to dark theme
  Future<void> setDarkTheme() async {
    await setThemeMode(ThemeMode.dark);
  }

  /// Get theme mode name for display
  String get themeModeDisplayName {
    switch (_themeMode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }

  Future<void> _saveThemeMode(ThemeMode mode) async {
    try {
      // In a real app, this would save to Hive or SharedPreferences
      // For now, just simulate the operation
      await Future.delayed(const Duration(milliseconds: 100));
    } catch (e) {
      // Handle error silently
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
