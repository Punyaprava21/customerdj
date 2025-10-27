import 'dart:convert';
import 'package:customer/customer/service/token_helper.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'dart:io';

class RegisterService {
  static const String baseUrl =
      "https://admin.bhadraneemusic.com/api/couser/register";

  static Future<Map<String, dynamic>> register(
    Map<String, dynamic> data,
  ) async {
    // ✅ Pre-request log
    final timestamp = DateTime.now().toIso8601String();
    debugPrint(
      "🔄 [$timestamp] RegisterService.register() STARTED",
      wrapWidth: 1024,
    );

    final url = Uri.parse(baseUrl);
    debugPrint("➡️ [$timestamp] Sending request to: $url", wrapWidth: 1024);
    debugPrint("➡️ [$timestamp] Request body: $data", wrapWidth: 1024);

    try {
      // ✅ Quick internet check (optional, but helps debug)
      final hasInternet = await _checkInternet();
      debugPrint(
        "🌐 [$timestamp] Internet available: $hasInternet",
        wrapWidth: 1024,
      );
      if (!hasInternet) {
        throw Exception("No internet connection");
      }

      final response = await http.post(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: json.encode(data),
      );

      debugPrint(
        "➡️ [$timestamp] Status code: ${response.statusCode}",
        wrapWidth: 1024,
      );
      debugPrint(
        "➡️ [$timestamp] Response body (RAW): ${response.body}",
        wrapWidth: 1024,
      );

      final responseData = json.decode(response.body);
      debugPrint(
        "✅ [$timestamp] Parsed API Response Data: $responseData",
        wrapWidth: 1024,
      );

      if (responseData["access_token"] != null) {
        await TokenHelper.saveUserData(responseData);
        debugPrint(
          "✅ [$timestamp] Token saved: ${responseData["access_token"].substring(0, 20)}...",
          wrapWidth: 1024,
        );
      }

      debugPrint(
        "🔄 [$timestamp] RegisterService.register() COMPLETED",
        wrapWidth: 1024,
      );
      return responseData;
    } catch (e) {
      final errorTimestamp = DateTime.now().toIso8601String();
      debugPrint(
        "❌ [$errorTimestamp] Exception in RegisterService: $e",
        wrapWidth: 1024,
      );
      debugPrint(
        "❌ [$errorTimestamp] Stack trace: ${StackTrace.current}",
        wrapWidth: 1024,
      );
      rethrow; // Bubble up to controller
    }
  }

  // ✅ Simple internet check helper
  static Future<bool> _checkInternet() async {
    try {
      final result = await InternetAddress.lookup('www.google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }
}
