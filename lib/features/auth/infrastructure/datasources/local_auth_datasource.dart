import 'package:flutter/services.dart';

/// Reads and parses [assets/localUserData/userData.txt].
/// Format (one field per line):
///   username:value
///   password:value
///   nombre:value
class LocalAuthDatasource {
  static const _assetPath = 'assets/localUserData/userData.txt';

  Future<Map<String, String>> loadUserData() async {
    final raw = await rootBundle.loadString(_assetPath);
    final Map<String, String> data = {};
    for (final line in raw.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty || !trimmed.contains(':')) continue;
      final idx = trimmed.indexOf(':');
      final key = trimmed.substring(0, idx).trim();
      final value = trimmed.substring(idx + 1).trim();
      data[key] = value;
    }
    return data;
  }
}
