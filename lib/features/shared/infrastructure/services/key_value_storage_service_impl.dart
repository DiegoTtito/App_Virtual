import 'package:app_vcr/features/shared/infrastructure/services/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KeyValueStorageServiceImpl extends KeyValueStorageService {
  Future<SharedPreferences> getSharedPrefs() async {
    return await SharedPreferences.getInstance();
  }

  @override
  Future<T?> getValue<T>(String key) async {
    final prefs = await getSharedPrefs();
    switch (T) {
      case int:
        return prefs.getInt(key) as T?;
      case String:
        return prefs.getString(key) as T?;
      case bool:
        return prefs.getBool(key) as T?;

      default:
        throw UnimplementedError(
            "Get no está implementado para el tipo ${T.runtimeType}");
    }
  }

  @override
  Future<Set<String>> getAllKeys() async {
    final prefs = await getSharedPrefs();
    return prefs.getKeys();
  }

  @override
  Future<bool> removeKey(String key) async {
    try {
      final prefs = await getSharedPrefs();
      return await prefs.remove(key);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<void> setKeyValue<T>(String key, T value) async {
    final prefs = await getSharedPrefs();
    switch (T) {
      case int:
        prefs.setInt(key, value as int);
        break;
      case String:
        prefs.setString(key, value as String);
        break;
      case bool:
        prefs.setBool(key, value as bool);
        break;

      default:
        throw UnimplementedError(
            "Set no está implementado para el tipo ${T.runtimeType}");
    }
  }
}
