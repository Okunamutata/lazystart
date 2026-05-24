import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:{{name.snakeCase()}}/core/database/session_entry.dart';
import 'package:{{name.snakeCase()}}/core/database/settings_entry.dart';
import 'package:{{name.snakeCase()}}/objectbox.g.dart';

/// {@category Data}
final class Database {
  Database._({required FlutterSecureStorage secureStorage}) : _secureStorage = secureStorage;

  factory Database.serviceFactory({required FlutterSecureStorage secureStorage}) {
    return Database._(secureStorage: secureStorage);
  }

  static const String _apiTokenKey = 'api_token';
  static const String _userIdKey = 'user_id';
  static const String _debugAccessibilityKey = 'debug_accessibility';

  final FlutterSecureStorage _secureStorage;
  late Store _store;
  late Box<SessionEntry> _session;
  late Box<SettingsEntry> _settings;

  Future<void> init() async {
    _store = await openStore();
    _session = _store.box<SessionEntry>();
    _settings = _store.box<SettingsEntry>();
  }

  void close() => _store.close();

  Future<void> saveApiToken(String token) => _secureStorage.write(key: _apiTokenKey, value: token);
  Future<String?> getApiToken() => _secureStorage.read(key: _apiTokenKey);
  Future<void> deleteApiToken() => _secureStorage.delete(key: _apiTokenKey);

  Future<void> saveUserId(String id) => _secureStorage.write(key: _userIdKey, value: id);
  Future<String?> getUserId() => _secureStorage.read(key: _userIdKey);
  Future<void> deleteUserId() => _secureStorage.delete(key: _userIdKey);

  Future<void> clearSecureStorage() => _secureStorage.deleteAll();

  bool getDebugAccessibility() {
    final SettingsEntry? entry = _settings.query(SettingsEntry_.key.equals(_debugAccessibilityKey)).build().findFirst();
    if (entry?.jsonValue == null) return false;
    return jsonDecode(entry!.jsonValue!) as bool;
  }

  Future<void> setDebugAccessibility({required bool enabled}) async {
    _settings.put(SettingsEntry(key: _debugAccessibilityKey, jsonValue: jsonEncode(enabled)));
  }

  dynamic getSessionValue(String key) {
    final SessionEntry? entry = _session.query(SessionEntry_.key.equals(key)).build().findFirst();
    if (entry?.jsonValue == null) return null;
    return jsonDecode(entry!.jsonValue!);
  }

  Future<void> putSessionValue(String key, dynamic value) async {
    _session.put(SessionEntry(key: key, jsonValue: jsonEncode(value)));
  }

  Future<void> deleteSessionValue(String key) async {
    _session.query(SessionEntry_.key.equals(key)).build().remove();
  }

  Future<void> clearSession() async {
    _session.removeAll();
  }
}
