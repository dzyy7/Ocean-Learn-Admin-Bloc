import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static StorageService? _instance;
  static SharedPreferences? _preferences;

  // Singleton pattern
  static Future<StorageService> getInstance() async {
    _instance ??= StorageService();
    _preferences ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  // Keys
  static const String TOKEN_KEY = 'token';
  static const String EMAIL_KEY = 'email';
  static const String NAME_KEY = 'name';
  static const String ROLE_KEY = 'role';

  // Save user data
  Future<void> saveUserData({
    required String token,
    required String email,
    required String name,
    required String role,
  }) async {
    await _preferences!.setString(TOKEN_KEY, token);
    await _preferences!.setString(EMAIL_KEY, email);
    await _preferences!.setString(NAME_KEY, name);
    await _preferences!.setString(ROLE_KEY, role);
  }

  // Get token
  String? getToken() {
    return _preferences!.getString(TOKEN_KEY);
  }

  // Get email
  String? getEmail() {
    return _preferences!.getString(EMAIL_KEY);
  }

  // Get name
  String? getName() {
    return _preferences!.getString(NAME_KEY);
  }

  // Get role
  String? getRole() {
    return _preferences!.getString(ROLE_KEY);
  }

  // Check if logged in
  bool isLoggedIn() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }

  // Clear all data
  Future<void> clearUserData() async {
    await _preferences!.remove(TOKEN_KEY);
    await _preferences!.remove(EMAIL_KEY);
    await _preferences!.remove(NAME_KEY);
    await _preferences!.remove(ROLE_KEY);
  }

  // Print storage data (for debugging)
  void printStorageData() {
    print('Token: ${getToken()}');
    print('Email: ${getEmail()}');
    print('Name: ${getName()}');
    print('Role: ${getRole()}');
  }
}