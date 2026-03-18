import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalService {
  SharedPreferences? _prefs;

  // Singleton pattern
  static final LocalService _instance = LocalService._internal();
  static LocalService get instance => _instance;

  LocalService._internal();

  Future<LocalService> init() async {
    _prefs = await SharedPreferences.getInstance();
    debugPrint('✅ LocalService initialized');
    return this;
  }

  // String operations
  Future<bool> setString(String key, String value) async {
    if (_prefs == null) {
      debugPrint('⚠️ LocalService not initialized');
      return false;
    }
    final result = await _prefs!.setString(key, value);
    debugPrint('💾 Saved string: $key');
    return result;
  }

  String? getString(String key) {
    if (_prefs == null) {
      debugPrint('⚠️ LocalService not initialized');
      return null;
    }
    return _prefs!.getString(key);
  }

  // Int operations
  Future<bool> setInt(String key, int value) async {
    if (_prefs == null) return false;
    final result = await _prefs!.setInt(key, value);
    debugPrint('💾 Saved int: $key = $value');
    return result;
  }

  int? getInt(String key) {
    if (_prefs == null) return null;
    return _prefs!.getInt(key);
  }

  // Bool operations
  Future<bool> setBool(String key, bool value) async {
    if (_prefs == null) return false;
    final result = await _prefs!.setBool(key, value);
    debugPrint('💾 Saved bool: $key = $value');
    return result;
  }

  bool? getBool(String key) {
    if (_prefs == null) return null;
    return _prefs!.getBool(key);
  }

  // Double operations
  Future<bool> setDouble(String key, double value) async {
    if (_prefs == null) return false;
    final result = await _prefs!.setDouble(key, value);
    debugPrint('💾 Saved double: $key = $value');
    return result;
  }

  double? getDouble(String key) {
    if (_prefs == null) return null;
    return _prefs!.getDouble(key);
  }

  // StringList operations
  Future<bool> setStringList(String key, List<String> value) async {
    if (_prefs == null) return false;
    final result = await _prefs!.setStringList(key, value);
    debugPrint('💾 Saved string list: $key (${value.length} items)');
    return result;
  }

  List<String>? getStringList(String key) {
    if (_prefs == null) return null;
    return _prefs!.getStringList(key);
  }

  // JSON operations
  Future<bool> setJson(String key, Map<String, dynamic> value) async {
    if (_prefs == null) return false;
    final jsonString = jsonEncode(value);
    final result = await _prefs!.setString(key, jsonString);
    debugPrint('💾 Saved JSON: $key');
    return result;
  }

  Map<String, dynamic>? getJson(String key) {
    if (_prefs == null) return null;
    final jsonString = _prefs!.getString(key);
    if (jsonString == null) return null;
    try {
      return jsonDecode(jsonString) as Map<String, dynamic>;
    } catch (e) {
      debugPrint('❌ Error parsing JSON for key $key: $e');
      return null;
    }
  }

  // Remove operations
  Future<bool> remove(String key) async {
    if (_prefs == null) return false;
    final result = await _prefs!.remove(key);
    debugPrint('🗑️ Removed: $key');
    return result;
  }

  Future<bool> clear() async {
    if (_prefs == null) return false;
    final result = await _prefs!.clear();
    debugPrint('🗑️ Cleared all data');
    return result;
  }

  // Utility methods
  bool containsKey(String key) {
    if (_prefs == null) return false;
    return _prefs!.containsKey(key);
  }

  Set<String> getKeys() {
    if (_prefs == null) return {};
    return _prefs!.getKeys();
  }

  // Check if initialized
  bool get isInitialized => _prefs != null;
}
