import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _isRegisteredKey = "isRegistered";
  static const String _emailKey = "email";
  static const String _passwordKey = "password";

  // Simpan status sudah daftar
  static Future<void> setRegistered(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isRegisteredKey, value);
  }

  static Future<bool> isRegistered() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isRegisteredKey) ?? false;
  }

  // Simpan akun (email & password)
  static Future<void> saveAccount(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
    await prefs.setString(_passwordKey, password);
  }

  // Cek login
  static Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_emailKey);
    final savedPassword = prefs.getString(_passwordKey);

    return savedEmail == email && savedPassword == password;
  }
}
