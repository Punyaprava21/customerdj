import 'dart:convert';
import 'package:customer/customer/service/token_helper.dart';
import 'package:flutter/foundation.dart'; // For debugPrint
import 'package:http/http.dart' as http;

class AvailabilityService {
  static const String baseUrl =
      "https://admin.bhadraneemusic.com/api/customer/availability";
  // In availability_service.dart - Update checkAvailability method
  static Future<Map<String, dynamic>> checkAvailability(String date) async {
    final url = Uri.parse(baseUrl).replace(queryParameters: {'date': date});

    debugPrint("➡️ Checking availability for date: $date");
    debugPrint("➡️ Full URL: $url");

    try {
      final response = await http.get(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",

          "Authorization": "Bearer ${await TokenHelper.getToken() ?? ''}",
        },
      );

      debugPrint("➡️ Status code: ${response.statusCode}"); // ✅ Log status
      debugPrint("➡️ Response body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception(
          "Server error ${response.statusCode}: ${response.body}",
        );
      }

      final responseData = json.decode(response.body);
      debugPrint("✅ Parsed response: $responseData");

      return responseData;
    } catch (e) {
      debugPrint("❌ Service error: $e");
      rethrow; // Pass detailed error up
    }
  }
}
