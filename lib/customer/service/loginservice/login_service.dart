import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:customer/customer/service/token_helper.dart';

class LoginService {
  static const String _loginUrl =
      "https://admin.bhadraneemusic.com/api/couser/login";

  /// 🔐 LOGIN USER
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final timestamp = DateTime.now().toIso8601String();
    _log("🔄 [$timestamp] LoginService.login() STARTED");

    final Uri url = Uri.parse(_loginUrl);
    final body = jsonEncode({
      "email": email.trim(),
      "password": password.trim(),
    });

    _log("📤 [$timestamp] Request URL: $url");
    _log("📤 [$timestamp] Request Body: $body");

    try {
      final hasInternet = await _checkInternet();
      if (!hasInternet) throw Exception("No internet connection");

      final response = await http
          .post(
            url,
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
            },
            body: body,
          )
          .timeout(
            const Duration(seconds: 15),
            onTimeout: () => throw Exception("Request timed out"),
          );

      _log("📦 [$timestamp] Status Code: ${response.statusCode}");
      _log("📦 [$timestamp] Raw Response: ${response.body}");

      Map<String, dynamic> responseData;
      try {
        responseData = jsonDecode(response.body);
      } catch (_) {
        throw FormatException("Invalid JSON: ${response.body}");
      }

      if (response.statusCode == 200 && responseData["access_token"] != null) {
        await TokenHelper.saveUserData(responseData);
        final token = responseData["access_token"];
        final customer = responseData["customer"];

        _log(
          "✅ [$timestamp] Login Success → Token saved: "
          "${token.toString().substring(0, 20)}...",
        );
        _log("👤 User: ${customer["name"]} | Email: ${customer["email"]}");
      } else {
        _log("⚠️ [$timestamp] Login Failed → ${responseData["message"]}");
      }

      _log("🔚 [$timestamp] LoginService.login() COMPLETED");
      return responseData;
    } catch (e, stack) {
      _log("❌ [$timestamp] Exception: $e");
      _log("🧠 Stack: $stack");
      rethrow;
    }
  }

  /// 🌐 Internet check
  static Future<bool> _checkInternet() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  /// 🪶 Debug logger
  static void _log(String message) {
    if (kDebugMode) debugPrint(message, wrapWidth: 1024);
  }
}

  /// 👤 FETCH PROFILE (Example of passing token)
  // static Future<Map<String, dynamic>> fetchProfile() async {
  //   final timestamp = DateTime.now().toIso8601String();
  //   final url = Uri.parse(
  //     "https://test.dailyodianews.in/api/couser/profile",
  //   ); // Adjust endpoint

  //   debugPrint("🔄 [$timestamp] Fetching profile...");

  //   try {
  //     final authHeader = await TokenHelper.getAuthHeader();
  //     if (authHeader == null)
  //       throw Exception("No token available — user not logged in.");

  //     debugPrint("🔑 [$timestamp] Using Auth Header: $authHeader");

  //     final response = await http.get(
  //       url,
  //       headers: {"Accept": "application/json", "Authorization": authHeader},
  //     );

  //     debugPrint("📦 [$timestamp] Profile status: ${response.statusCode}");
  //     debugPrint("📦 [$timestamp] Profile raw: ${response.body}");

  //     final responseData = jsonDecode(response.body);
  //     return responseData;
  //   } catch (e, stack) {
  //     debugPrint("❌ [$timestamp] Exception in fetchProfile: $e");
  //     debugPrint("🧠 Stack trace: $stack");
  //     rethrow;
  //   }
  // }

  // /// 🌐 Simple Internet Check
