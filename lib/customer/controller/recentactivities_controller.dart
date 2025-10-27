import 'package:customer/customer/service/recentactivitiesservice/recentactivities_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecentActivitiesController extends GetxController {
  var recentActivities = <Activity>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecentActivities();
  }

  Future<void> fetchRecentActivities() async {
    try {
      isLoading.value = true;
      final activities = await RecentactivitiesService.fetchRecentActivities();
      recentActivities.assignAll(activities);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch recent activities: $e',
        backgroundColor: const Color(0xFFE53935),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 5),
      );
    } finally {
      isLoading.value = false;
    }
  }
}