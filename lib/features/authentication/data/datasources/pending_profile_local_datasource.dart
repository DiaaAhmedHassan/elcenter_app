import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Raw JSON persistence for sign-up data waiting for email verification.
class PendingProfileLocalDatasource {
  PendingProfileLocalDatasource(this._prefs);

  final SharedPreferences _prefs;

  Future<void> write(String key, Map<String, dynamic> json) async {
    final saved = await _prefs.setString(key, jsonEncode(json));
    if (!saved) throw StateError('Could not persist pending profile');
  }

  Map<String, dynamic>? read(String key) {
    final raw = _prefs.getString(key);
    return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
  }

  Future<void> remove(String key) => _prefs.remove(key);
}
