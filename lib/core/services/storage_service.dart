import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call StorageService.init() first.');
    }
    return _prefs!;
  }

  // User Methods
  static Future<Map<String, dynamic>?> getUser() async {
    final userString = prefs.getString('user');
    if (userString != null) {
      return json.decode(userString);
    }
    return null;
  }

  static Future<void> saveUser(Map<String, dynamic> user) async {
    await prefs.setString('user', json.encode(user));
  }

  static Future<void> removeUser() async {
    await prefs.remove('user');
  }

  // Cards Methods
  static Future<List<Map<String, dynamic>>> getCards() async {
    final cardsString = prefs.getString('cards');
    if (cardsString != null) {
      final List<dynamic> cardsJson = json.decode(cardsString);
      return cardsJson.cast<Map<String, dynamic>>();
    }
    return [];
  }

  static Future<void> saveCards(List<Map<String, dynamic>> cards) async {
    await prefs.setString('cards', json.encode(cards));
  }

  // Contacts Methods
  static Future<List<Map<String, dynamic>>> getContacts() async {
    final contactsString = prefs.getString('contacts');
    if (contactsString != null) {
      final List<dynamic> contactsJson = json.decode(contactsString);
      return contactsJson.cast<Map<String, dynamic>>();
    }
    return [];
  }

  static Future<void> saveContacts(List<Map<String, dynamic>> contacts) async {
    await prefs.setString('contacts', json.encode(contacts));
  }

  // Theme Colors Methods
  static Future<Map<String, String>> getUserColors() async {
    final colorsString = prefs.getString('userColors');
    if (colorsString != null) {
      final Map<String, dynamic> colorsJson = json.decode(colorsString);
      return colorsJson.cast<String, String>();
    }
    return {};
  }

  static Future<void> saveUserColors(Map<String, String> colors) async {
    await prefs.setString('userColors', json.encode(colors));
  }

  // Settings Methods
  static Future<bool> getDarkMode() async {
    return prefs.getBool('darkMode') ?? false;
  }

  static Future<void> saveDarkMode(bool isDarkMode) async {
    await prefs.setBool('darkMode', isDarkMode);
  }

  static Future<String> getLanguage() async {
    return prefs.getString('language') ?? 'ar';
  }

  static Future<void> saveLanguage(String language) async {
    await prefs.setString('language', language);
  }

  // Auth Token Methods
  static Future<String?> getAuthToken() async {
    return prefs.getString('authToken');
  }

  static Future<void> saveAuthToken(String token) async {
    await prefs.setString('authToken', token);
  }

  static Future<void> removeAuthToken() async {
    await prefs.remove('authToken');
  }

  // Clear All Data
  static Future<void> clearAll() async {
    await prefs.clear();
  }
}
