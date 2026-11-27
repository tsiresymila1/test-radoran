import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Variables marked "keep between launches": loaded from the device's secure storage once at startup, written on every change.
abstract final class Persistence {
  static const FlutterSecureStorage _storage = FlutterSecureStorage();
  static Map<String, String> _values = {};

  /// Call before `runApp`. If the storage is unavailable the variables keep their initial values.
  static Future<void> load() async {
    try {
      _values = await _storage.readAll();
    } catch (_) {}
  }

  static String readString(String key, String fallback) => _values[key] ?? fallback;
  static int readInt(String key, int fallback) => int.tryParse(_values[key] ?? '') ?? fallback;
  static double readDouble(String key, double fallback) => double.tryParse(_values[key] ?? '') ?? fallback;
  static bool readBool(String key, bool fallback) => switch (_values[key]) {
        'true' => true,
        'false' => false,
        _ => fallback,
      };

  static void write(String key, Object value) {
    _values[key] = value.toString();
    _storage.write(key: key, value: value.toString()).catchError((Object _) {});
  }
}
