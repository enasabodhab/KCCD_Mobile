// lib/data/services/preferences_service.dart
import 'package:kccd_user/data/models/register_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth_model.dart';

class PreferencesService {
  final SharedPreferences _prefs;

  // Constructor that requires SharedPreferences
  PreferencesService(this._prefs);

  // حفظ بيانات المستخدم
  Future<void> saveUserData(AuthModel authModel) async {
    await Future.wait([
      _prefs.setString('auth_token', authModel.token!),
      _prefs.setString('user_role', authModel.roles!.last.roleName!),
      _prefs.setInt('user_id', authModel.user!.id!),
      _prefs.setString(
        'user_name',
        "${authModel.user!.firstName} ${authModel.user!.lastName}",
      ),
    ]);
  }

  Future<void> saveFcm(String token) async {
    await Future.wait([_prefs.setString('device_token', token)]);
  }

  Future<void> saveUserDataRegister(RegisterModel registerModel) async {
    await Future.wait([
      _prefs.setString('auth_token', registerModel.token!),
      _prefs.setString('user_role', registerModel.role!.roleName!),
      _prefs.setInt('user_id', registerModel.user!.id!),
      _prefs.setString(
        'user_name',
        "${registerModel.user!.firstName} ${registerModel.user!.lastName}",
      ),
    ]);
  }

  // جلب التوكن
  String? get token => _prefs.getString('auth_token');

  // جلب دور المستخدم
  String? get userRole => _prefs.getString('user_role');
  String? get deviceToken => _prefs.getString('device_token');

  // جلب معرف المستخدم
  int? get userId => _prefs.getInt('user_id');

  // جلب اسم المستخدم
  String? get userName => _prefs.getString('user_name');

  // التحقق من وجود مستخدم مسجل
  bool get isLoggedIn => _prefs.getString('auth_token') != null;

  // حذف جميع البيانات
  Future<void> clearAllData() async {
    await _prefs.clear();
  }

  // طريقة مختصرة للحفظ
  Future<void> setValue<T>(String key, T value) async {
    switch (T) {
      case const (String):
        await _prefs.setString(key, value as String);
      case const (int):
        await _prefs.setInt(key, value as int);
      case const (bool):
        await _prefs.setBool(key, value as bool);
      case const (double):
        await _prefs.setDouble(key, value as double);
      case const (List<String>):
        await _prefs.setStringList(key, value as List<String>);
      default:
        throw Exception('Unsupported type');
    }
  }

  // طريقة مختصرة للجلب
  T? getValue<T>(String key) {
    switch (T) {
      case const (String):
        return _prefs.getString(key) as T?;
      case const (int):
        return _prefs.getInt(key) as T?;
      case const (bool):
        return _prefs.getBool(key) as T?;
      case const (double):
        return _prefs.getDouble(key) as T?;
      case const (List<String>):
        return _prefs.getStringList(key) as T?;
      default:
        throw Exception('Unsupported type');
    }
  }
}
