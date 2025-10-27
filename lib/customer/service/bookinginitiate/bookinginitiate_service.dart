import 'dart:convert';
import 'package:customer/customer/service/token_helper.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class BookingInitiateService {
  static const String baseUrl =
      "https://admin.bhadraneemusic.com/api/customer/bookings/initiate";

  static const String verifyPaymentUrl =
      "https://admin.bhadraneemusic.com/api/customer/payments/verify";

  // ---------- Initiate Booking ----------
  static Future<Map<String, dynamic>> initiateBooking(
    Map<String, dynamic> data,
  ) async {
    final url = Uri.parse(baseUrl);

    debugPrint("🚀 BookingInitiateService.initiateBooking STARTED");
    debugPrint("➡️ URL: $url");
    debugPrint("➡️ Request body: $data");

    try {
      final response = await http.post(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer ${await TokenHelper.getToken() ?? ''}",
        },
        body: json.encode(data),
      );

      debugPrint("➡️ Status code: ${response.statusCode}");
      debugPrint("➡️ Response body: ${response.body}");

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
          "Server error ${response.statusCode}: ${response.body}",
        );
      }

      final responseData = json.decode(response.body);
      debugPrint("✅ Parsed response: $responseData");

      return responseData;
    } catch (e) {
      debugPrint("❌ Service error: $e");
      rethrow;
    }
  }

  // ---------- Verify Payment ----------
  static Future<Map<String, dynamic>> verifyPayment({
    required String paymentId,
    required String orderId,
    required String signature,
  }) async {
    final url = Uri.parse(verifyPaymentUrl);

    debugPrint("🚀 BookingInitiateService.verifyPayment STARTED");
    debugPrint("➡️ URL: $url");
    debugPrint("➡️ Payment ID: $paymentId");
    debugPrint("➡️ Order ID: $orderId");
    debugPrint("➡️ Signature: $signature");

    try {
      final response = await http.post(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer ${await TokenHelper.getToken() ?? ''}",
        },
        body: json.encode({
          "razorpay_payment_id": paymentId,
          "razorpay_order_id": orderId,
          "razorpay_signature": signature,
        }),
      );

      debugPrint("➡️ Status code: ${response.statusCode}");
      debugPrint("➡️ Response body: ${response.body}");

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
          "Server error ${response.statusCode}: ${response.body}",
        );
      }

      final responseData = json.decode(response.body);
      debugPrint("✅ Payment verification response: $responseData");

      return responseData;
    } catch (e) {
      debugPrint("❌ Payment verification error: $e");
      rethrow;
    }
  }
}
