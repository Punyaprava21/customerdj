import 'package:shared_preferences/shared_preferences.dart';

class TokenHelper {
  static const String _tokenKey = "token";
  static const String _tokenTypeKey = "token_type";
  static const String _userIdKey = "user_id";
  static const String _userNameKey = "user_name";
  static const String _userEmailKey = "user_email";

  /// Save token and user info
  static Future<void> saveUserData(Map<String, dynamic> response) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_tokenKey, response["access_token"] ?? "");
    await prefs.setString(_tokenTypeKey, response["token_type"] ?? "Bearer");

    if (response["customer"] != null) {
      await prefs.setInt(_userIdKey, response["customer"]["id"]);
      await prefs.setString(_userNameKey, response["customer"]["name"]);
      await prefs.setString(_userEmailKey, response["customer"]["email"]);
    }
  }

  /// Get full Authorization header
  static Future<String?> getAuthHeader() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    final tokenType = prefs.getString(_tokenTypeKey) ?? "Bearer";
    if (token != null && token.isNotEmpty) {
      return "$tokenType $token";
    }
    return null;
  }

  /// Get only token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  /// Get logged in user ID
  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_userIdKey);
  }

  /// Get logged in user name
  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userNameKey);
  }

  /// Clear all user data (Logout)
  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
