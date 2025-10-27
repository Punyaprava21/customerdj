import 'package:get/get.dart';
import 'package:intl/intl.dart';

class VehicleBookingController extends GetxController {
  final vehicles = <Vehicle>[].obs;

  final currentDate = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeVehicles();
    _updateDate();
  }

  void _initializeVehicles() {
    vehicles.value = [
      Vehicle(
        id: 1,
        name: 'Tata',
        dayStatus: BookingStatus.available,
        nightStatus: BookingStatus.booked,
      ),
      Vehicle(
        id: 2,
        name: 'Trekker',
        dayStatus: BookingStatus.notAvailable,
        nightStatus: BookingStatus.available,
      ),
      Vehicle(
        id: 3,
        name: 'Mahindra',
        dayStatus: BookingStatus.available,
        nightStatus: BookingStatus.available,
      ),
      Vehicle(
        id: 4,
        name: 'Eicher',
        dayStatus: BookingStatus.booked,
        nightStatus: BookingStatus.notAvailable,
      ),
      Vehicle(
        id: 5,
        name: 'Ashok Leyland',
        dayStatus: BookingStatus.available,
        nightStatus: BookingStatus.available,
      ),
      Vehicle(
        id: 6,
        name: 'Force Motors',
        dayStatus: BookingStatus.available,
        nightStatus: BookingStatus.booked,
      ),
    ];
  }

  void _updateDate() {
    final now = DateTime.now();
    final formatter = DateFormat('MMMM dd, yyyy');
    currentDate.value = formatter.format(now);
  }

  void bookVehicle(int vehicleId, bool isDay) {
    final index = vehicles.indexWhere((v) => v.id == vehicleId);
    if (index != -1) {
      final vehicle = vehicles[index];

      if (isDay && vehicle.dayStatus == BookingStatus.available) {
        vehicles[index] = vehicle.copyWith(dayStatus: BookingStatus.booked);
        Get.snackbar(
          'Success',
          'Vehicle ${vehicle.name} booked for Day shift',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
      } else if (!isDay && vehicle.nightStatus == BookingStatus.available) {
        vehicles[index] = vehicle.copyWith(nightStatus: BookingStatus.booked);
        Get.snackbar(
          'Success',
          'Vehicle ${vehicle.name} booked for Night shift',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary,
          colorText: Get.theme.colorScheme.onPrimary,
        );
      }
    }
  }

  void cancelBooking(int vehicleId, bool isDay) {
    final index = vehicles.indexWhere((v) => v.id == vehicleId);
    if (index != -1) {
      final vehicle = vehicles[index];

      if (isDay && vehicle.dayStatus == BookingStatus.booked) {
        vehicles[index] = vehicle.copyWith(dayStatus: BookingStatus.available);
        Get.snackbar(
          'Cancelled',
          'Booking cancelled for ${vehicle.name} - Day shift',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else if (!isDay && vehicle.nightStatus == BookingStatus.booked) {
        vehicles[index] = vehicle.copyWith(
          nightStatus: BookingStatus.available,
        );
        Get.snackbar(
          'Cancelled',
          'Booking cancelled for ${vehicle.name} - Night shift',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    }
  }
}

// Vehicle model
class Vehicle {
  final int id;
  final String name;
  final BookingStatus dayStatus;
  final BookingStatus nightStatus;

  Vehicle({
    required this.id,
    required this.name,
    required this.dayStatus,
    required this.nightStatus,
  });

  Vehicle copyWith({
    int? id,
    String? name,
    BookingStatus? dayStatus,
    BookingStatus? nightStatus,
  }) {
    return Vehicle(
      id: id ?? this.id,
      name: name ?? this.name,
      dayStatus: dayStatus ?? this.dayStatus,
      nightStatus: nightStatus ?? this.nightStatus,
    );
  }
}

// Booking status enum
enum BookingStatus { available, booked, notAvailable }
