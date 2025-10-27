import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VehicleAvailabilityController extends GetxController {
  final String selectedDate;
  final String selectedShift;
  var vehicles = [].obs;
  var isLoading = true.obs;

  VehicleAvailabilityController({
    required this.selectedDate,
    required this.selectedShift,
  });

  @override
  void onInit() {
    super.onInit();
    fetchVehicles();
  }

  Future<void> fetchVehicles() async {
    try {
      isLoading.value = true;
      // Simulated API call (replace with actual API call)
      await Future.delayed(const Duration(seconds: 2));
      vehicles.value = [
        {
          'number': 'MH01AB1234',
          'name': 'Toyota Innova',
          'price': '5000',
          'type': 'SUV',
          'isBookedDay': false,
          'isBookedNight': true,
        },
        {
          'number': 'MH02CD5678',
          'name': 'Maruti Swift',
          'price': '3000',
          'type': 'Hatchback',
          'isBookedDay': true,
          'isBookedNight': false,
        },
        {
          'number': 'MH03EF9012',
          'name': 'Hyundai Creta',
          'price': '4500',
          'type': 'SUV',
          'isBookedDay': false,
          'isBookedNight': false,
        },
      ];
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load vehicles: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error, color: Colors.white),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void bookVehicle(
    Map<String, dynamic> vehicle, {
    required String shift,
    required Function onSuccess,
  }) {
    try {
      print('Booking ${vehicle['name']} for $shift on $selectedDate');

      Get.snackbar(
        'Booking Initiated',
        'Proceeding to payment for ${vehicle['name']} ($shift)',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.check_circle, color: Colors.white),
      );
      onSuccess();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to book vehicle: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error, color: Colors.white),
      );
    }
  }
}
