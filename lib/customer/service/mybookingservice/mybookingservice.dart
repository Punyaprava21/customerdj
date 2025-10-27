import 'dart:convert';
import 'dart:io';
import 'package:customer/customer/models/mybooking_model.dart';
import 'package:customer/customer/service/token_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class BookingService {
  static const String baseUrl =
      "https://admin.bhadraneemusic.com/api/customer/bookings";

  /// Fetch bookings from API with optional filters: date, status, customerId
  static Future<List<Booking>> fetchBookings({
    String? date,
    String? status,
    String? customerId,
  }) async {
    final queryParameters = <String, String>{};
    if (date != null && date.isNotEmpty) queryParameters['date'] = date;
    if (status != null && status.isNotEmpty) queryParameters['status'] = status;
    if (customerId != null && customerId.isNotEmpty) {
      queryParameters['customer_id'] = customerId;
    }

    final url = Uri.parse(baseUrl).replace(queryParameters: queryParameters);

    debugPrint("➡️ Fetching bookings with params: $queryParameters");
    debugPrint("➡️ Full URL: $url");

    try {
      final token = await TokenHelper.getToken();
      if (token == null || token.isEmpty) {
        throw Exception("Authentication token is missing or invalid");
      }

      final response = await http
          .get(
            url,
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception("Request timed out"),
          );

      debugPrint("➡️ Status code: ${response.statusCode}");
      debugPrint("➡️ Response body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception(
          "Server error ${response.statusCode}: ${response.body}",
        );
      }

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (responseData['success'] != true) {
        throw Exception("API returned an error: ${response.body}");
      }

      final List<dynamic> bookingsJson = responseData['data'] ?? [];

      return bookingsJson
          .map((json) => Booking.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e, stackTrace) {
      debugPrint("❌ BookingService error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  static Future<void> downloadInvoice(String bookingId) async {
    final token = await TokenHelper.getToken();
    if (token == null || token.isEmpty) {
      throw Exception("Authentication token is missing or invalid");
    }

    final url = Uri.parse('$baseUrl/$bookingId/invoice');

    final response = await http.get(
      url,
      headers: {"Accept": "application/pdf", "Authorization": "Bearer $token"},
    );

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to download invoice: ${response.statusCode} - ${response.body}",
      );
    }

    final bytes = response.bodyBytes;

    if (kIsWeb) {
      // On Web: open in new tab
      // For simplicity, we can just show a snackbar instructing the user to download manually
      debugPrint("Web platform: download PDF manually using browser");
      return;
    }

    // On Mobile: save file locally and open
    final directory = await getApplicationDocumentsDirectory();
    final filePath = '${directory.path}/invoice_$bookingId.pdf';
    final file = File(filePath);
    await file.writeAsBytes(bytes, flush: true);

    await OpenFilex.open(filePath);
  }
}
