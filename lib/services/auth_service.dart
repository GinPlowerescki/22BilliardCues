import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _kNick = 'user_nick';
  static const _kPassword = 'user_password';
  static const _kLoggedIn = 'user_logged_in';
  static const _kOnboardingSeen = 'onboarding_seen';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kLoggedIn) ?? false;
  }

  static Future<bool> isOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kOnboardingSeen) ?? false;
  }

  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingSeen, true);
  }

  static Future<String?> getNick() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kNick);
  }

  /// Returns null on success, or an error message string.
  static Future<String?> register(String nick, String password) async {
    if (nick.trim().isEmpty) return 'Nickname cannot be empty';
    if (password.isEmpty) return 'Password cannot be empty';
    if (password.length < 4) return 'Password must be at least 4 characters';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kNick, nick.trim());
    await prefs.setString(_kPassword, password);
    await prefs.setBool(_kLoggedIn, true);
    return null;
  }

  /// Returns null on success, or an error message string.
  static Future<String?> login(String nick, String password) async {
    if (nick.trim().isEmpty) return 'Enter your nickname';
    if (password.isEmpty) return 'Enter your password';
    final prefs = await SharedPreferences.getInstance();
    final savedNick = prefs.getString(_kNick);
    final savedPassword = prefs.getString(_kPassword);
    if (savedNick == null) return 'No account found. Please register';
    if (savedNick != nick.trim() || savedPassword != password) {
      return 'Incorrect nickname or password';
    }
    await prefs.setBool(_kLoggedIn, true);
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kLoggedIn, false);
  }

  /// Returns null on success, or an error message.
  static Future<String?> updateNick(String nick) async {
    if (nick.trim().isEmpty) return 'Nickname cannot be empty';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kNick, nick.trim());
    return null;
  }

  /// Returns null on success, or an error message.
  static Future<String?> updatePassword(
      String current, String newPass) async {
    if (newPass.length < 4) return 'Password must be at least 4 characters';
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_kPassword);
    if (saved != current) return 'Current password is incorrect';
    await prefs.setString(_kPassword, newPass);
    return null;
  }

  static Future<void> deleteAccount() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kNick);
    await prefs.remove(_kPassword);
    await prefs.setBool(_kLoggedIn, false);
  }
}
