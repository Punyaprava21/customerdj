import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:customer/customer/service/token_helper.dart';

class Activity {
  final int id;
  final String activityName;
  final String createdAt;

  Activity({
    required this.id,
    required this.activityName,
    required this.createdAt,
  });

  factory Activity.fromJson(Map<String, dynamic> json) {
    return Activity(
      id: json['id'] ?? 0,
      activityName: json['activity_name'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}

class RecentactivitiesService {
  static const String baseUrl = "https://admin.bhadraneemusic.com/api/activities/latest";

  static Future<List<Activity>> fetchRecentActivities({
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

    debugPrint("➡️ Fetching activities with params: $queryParameters");
    debugPrint("➡️ Full URL: $url");

    try {
      final token = await TokenHelper.getToken();
      if (token == null || token.isEmpty) {
        throw Exception("Authentication token is missing or invalid");
      }

      final response = await http.get(
        url,
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      ).timeout(
        const Duration(seconds: 30),
        onTimeout: () => throw Exception("Request timed out"),
      );

      debugPrint("➡️ Status code: ${response.statusCode}");
      debugPrint("➡️ Response body: ${response.body}");

      if (response.statusCode != 200) {
        throw Exception("Server error ${response.statusCode}: ${response.body}");
      }

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (responseData['success'] != true) {
        throw Exception("API returned an error: ${response.body}");
      }

      final List<dynamic> activitiesJson = responseData['data'] ?? [];

      return activitiesJson.map((json) => Activity.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e, stackTrace) {
      debugPrint("❌ RecentactivitiesService error: $e");
      debugPrint(stackTrace.toString());
      rethrow;
    }
  }
}