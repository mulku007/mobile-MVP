import 'package:shared_preferences/shared_preferences.dart';
import '../models/promoteur.dart';
import 'dart:convert';

class SessionManager {
  static const String _keyPromoteur = 'promoteur';

  static Future<void> savePromoteur(Promoteur promoteur) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_keyPromoteur, jsonEncode(promoteur.toMap()));
  }

  static Future<Promoteur?> getPromoteur() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_keyPromoteur);
    if (jsonString != null) {
      final map = jsonDecode(jsonString);
      return Promoteur.fromMap(map);
    }
    return null;
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyPromoteur);
  }
}
