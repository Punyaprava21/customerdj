import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:customer/customer/service/token_helper.dart';

class CustomerProfile {
  final int id;
  final String name;
  final String email;
  final String contactNo;
  final String address;
  final String createdAt;
  final String updatedAt;
  final String? googleId;

  CustomerProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.contactNo,
    required this.address,
    required this.createdAt,
    required this.updatedAt,
    this.googleId,
  });

  factory CustomerProfile.fromJson(Map<String, dynamic> json) {
    return CustomerProfile(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      contactNo: json['contact_no'] as String,
      address: json['address'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      googleId: json['google_id'] as String?,
    );
  }
}

class CustomerprofileService {
  static Future<CustomerProfile> fetchProfile() async {
    const url = 'https://admin.bhadraneemusic.com/api/customer/profile';

    debugPrint("➡️ Fetching profile from: $url");

    try {
      final token = await TokenHelper.getToken();
      if (token == null || token.isEmpty) {
        throw Exception("Authentication token is missing or invalid");
      }

      final response = await http
          .get(
            Uri.parse(url),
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

      return CustomerProfile.fromJson(responseData['data']);
    } catch (e, stackTrace) {
      debugPrint("❌ ProfileService error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }

  static Future<CustomerProfile> updateProfile({
    required String name,
    required String email,
    required String phoneNumber,
    required String address,
  }) async {
    const url = 'https://admin.bhadraneemusic.com/api/customer/profile';

    debugPrint("➡️ Updating profile at: $url");

    try {
      final token = await TokenHelper.getToken();
      if (token == null || token.isEmpty) {
        throw Exception("Authentication token is missing or invalid");
      }

      final response = await http
          .post(
            Uri.parse(url),
            headers: {
              "Accept": "application/json",
              "Content-Type": "application/json",
              "Authorization": "Bearer $token",
            },
            body: json.encode({
              'name': name,
              'email': email,
              'phone_number': phoneNumber,
              'address': address,
            }),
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

      return CustomerProfile.fromJson(responseData['data']);
    } catch (e, stackTrace) {
      debugPrint("❌ ProfileService update error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }
}
