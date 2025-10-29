import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  static const String _themeKey = 'isDarkMode';

  ThemeProvider() {
    _loadThemePreference();
  }

  bool get isDarkMode => _isDarkMode;

  // Load saved theme preference
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool(_themeKey) ?? false;
    notifyListeners();
  }

  // Toggle theme and save preference
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, _isDarkMode);
    notifyListeners();
  }

  // Light Theme
  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: Color(0xffE12601),
      scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      colorScheme: ColorScheme.light(
        primary: Color(0xffE12601),
        secondary: Color(0xffE12601),
        surface: Colors.white,
        background: const Color(0xFFFFFFFF),
      ),
      useMaterial3: true,
    );
  }

  // Dark Theme
  ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: Color(0xffE12601),
      scaffoldBackgroundColor: const Color(0xFF111315),
      colorScheme: ColorScheme.dark(
        primary: Color(0xffE12601),
        secondary: Color(0xffE12601),
        surface: const Color(0xFF2D2D2D),
        background: const Color(0xFF111315),
      ),
      useMaterial3: true,
    );
  }

  // Get current theme
  ThemeData get currentTheme => _isDarkMode ? darkTheme : lightTheme;

  // Helper methods for commonly used colors
  Color get backgroundColor => _isDarkMode ? const Color(0xFF111315) : const Color(0xFFF9FAFB);
  Color get cardColor => _isDarkMode ? const Color(0xFF1E2124) : Colors.white;
  Color get textColor => _isDarkMode ? Colors.white : Colors.black;
  Color get subtitleColor => _isDarkMode ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
  Color get borderColor => _isDarkMode ? const Color(0xFF374151) : const Color(0xFFE5E7EB);
  Color get searchBarColor => _isDarkMode ? const Color(0xFF1E2124) : const Color(0xFFF6F6F6);
  Color get iconColor => _isDarkMode ? Colors.white : Colors.black;
  
  // Dashboard card colors for dark mode
  Color getDashboardCardBackground(Color lightColor) {
    if (_isDarkMode) {
      return const Color(0xFF1E2124);
    }
    return lightColor;
  }

  Color getOrderItemBackground() {
    return _isDarkMode ? const Color(0xFF2A2D31) : const Color(0xFFF9FAFB);
  }
}

