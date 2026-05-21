import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  bool _modoEscuro = false;
  late SharedPreferences _prefs;

  bool get modoEscuro => _modoEscuro;

  ThemeController() {
    _loadTheme();
  }

  void _loadTheme() async {
    _prefs = await SharedPreferences.getInstance();
    _modoEscuro = _prefs.getBool("darkMode") ?? false;
    notifyListeners();
  }

  void toggleTheme() async {
    _modoEscuro = !_modoEscuro;
    await _prefs.setBool("darkMode", _modoEscuro);
    notifyListeners();
  }
}
