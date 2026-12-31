import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/pledge.dart';

/// Offline-first persistence service backed by [SharedPreferences].
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const String _remindedAlertIdsKey = 'zootrail_reminded_alert_ids';
  static const String _pledgesKey = 'zootrail_pledges_json';
  static const String _darkModeKey = 'zootrail_dark_mode';

  Set<String> loadRemindedAlertIds() {
    return (_prefs.getStringList(_remindedAlertIdsKey) ?? const <String>[]).toSet();
  }

  Future<void> saveRemindedAlertIds(Set<String> ids) async {
    await _prefs.setStringList(_remindedAlertIdsKey, ids.toList()..sort());
  }

  List<ConservationPledge>? loadPledges() {
    final raw = _prefs.getString(_pledgesKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => ConservationPledge.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> savePledges(List<ConservationPledge> pledges) async {
    final encoded = jsonEncode(pledges.map((p) => p.toJson()).toList());
    await _prefs.setString(_pledgesKey, encoded);
  }

  bool? loadDarkModeOverride() => _prefs.getBool(_darkModeKey);

  Future<void> saveDarkModeOverride(bool isDark) async {
    await _prefs.setBool(_darkModeKey, isDark);
  }
}
