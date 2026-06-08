import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  final SharedPreferences prefs;

  bool _isDarkMode = false;
  String _language = 'English';
  Locale _locale = const Locale('en', 'US');

  SettingsProvider(this.prefs) {
    _loadSettings();
  }

  bool get isDarkMode => _isDarkMode;
  String get language => _language;
  Locale get locale => _locale;

  Future<void> _loadSettings() async {
    _isDarkMode = prefs.getBool('dark_mode') ?? false;
    _language = prefs.getString('language') ?? 'English';
    _updateLocale();
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    _isDarkMode = value;
    await prefs.setBool('dark_mode', value);
    notifyListeners();
  }

  Future<void> setLanguage(String lang) async {
    _language = lang;
    await prefs.setString('language', lang);
    _updateLocale();
    notifyListeners();
  }

  void _updateLocale() {
    switch (_language) {
      case 'Türkçe':
        _locale = const Locale('tr', 'TR');
        break;
      case 'العربية':
        _locale = const Locale('ar', 'SA');
        break;
      default:
        _locale = const Locale('en', 'US');
    }
  }
}