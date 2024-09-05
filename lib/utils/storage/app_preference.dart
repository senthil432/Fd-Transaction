import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPref {
  final String _token = "Token";

  static SharedPreferences? _preferences;

  AppSharedPref._privateConstructor();

  static final AppSharedPref instance = AppSharedPref._privateConstructor();

  static Future<AppSharedPref> getInstance() async {
    return AppSharedPref.instance;
  }

  initSetup() async {
    _preferences = await SharedPreferences.getInstance();
  }

  void _saveToDisk<T>(String key, T content) {
    if (content is String) {
      _preferences?.setString(key, content);
    }
    if (content is bool) {
      _preferences?.setBool(key, content);
    }
    if (content is int) {
      _preferences?.setInt(key, content);
    }
    if (content is double) {
      _preferences?.setDouble(key, content);
    }
    if (content is List<String>) {
      _preferences?.setStringList(key, content);
    }
  }

  dynamic _getFromDisk(String key) {
    var value = _preferences!.get(key);
    return value;
  }


  // Token
  set token(String value) {
    _saveToDisk(_token, value);
  }

  String get token {
    var data = _getFromDisk(_token);
    if (data != null) {
      return data;
    }
    return '';
  }
}