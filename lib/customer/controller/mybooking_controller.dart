import 'package:customer/customer/models/mybooking_model.dart';
import 'package:customer/customer/service/mybookingservice/mybookingservice.dart';
import 'package:get/get.dart';

class MyBookingsController extends GetxController {
  // Reactive variables
  var isLoading = false.obs;
  var bookings = <Booking>[].obs; // All bookings from API
  var filteredBookings = <Booking>[].obs; // Bookings after filters
  var searchQuery = ''.obs;

  // Filters
  var selectedShift = 'All'.obs; // 'All', 'day', 'night'
  var selectedDate = ''.obs; // YYYY-MM-DD

  @override
  void onInit() {
    fetchBookings(); // Fetch bookings when controller initializes
    super.onInit();
  }

  /// Fetch bookings from API with optional filters
  void fetchBookings({String? date, String? status, String? customerId}) async {
    try {
      isLoading(true);
      final response = await BookingService.fetchBookings(
        date: date,
        status: status,
        customerId: customerId,
      );
      bookings.assignAll(response);
      applyFilters();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to load bookings: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading(false);
    }
  }

  /// Apply all filters: search, shift, date
  void applyFilters() {
    var filtered = bookings.toList();

    // Apply shift filter
    if (selectedShift.value != 'All') {
      filtered = filtered
          .where(
            (booking) =>
                booking.shift.toLowerCase() ==
                selectedShift.value.toLowerCase(),
          )
          .toList();
    }

    // Apply date filter
    if (selectedDate.value.isNotEmpty) {
      filtered = filtered
          .where((booking) => booking.date == selectedDate.value)
          .toList();
    }

    // Apply search query filter
    if (searchQuery.value.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      filtered = filtered.where((booking) {
        return booking.startingPlace.toLowerCase().contains(query) ||
            booking.endingPlace.toLowerCase().contains(query) ||
            booking.description.toLowerCase().contains(query) ||
            booking.vehicle.name.toLowerCase().contains(query);
      }).toList();
    }

    filteredBookings.assignAll(filtered);
  }

  /// Set search query and apply filters
  void setSearchQuery(String query) {
    searchQuery.value = query;
    applyFilters();
  }

  /// Set shift filter: 'All', 'day', 'night'
  void setShiftFilter(String shift) {
    selectedShift.value = shift;
    applyFilters();
  }

  /// Set date filter: format 'YYYY-MM-DD'
  void setDateFilter(String date) {
    selectedDate.value = date;
    applyFilters();
  }

  /// Handle “Pay Now” action for a booking
  void payNow(int index) {
    final booking = filteredBookings[index];
    Get.snackbar(
      'Info',
      'Payment functionality not implemented for booking ID: ${booking.id}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  /// Calculate total pending amount for filtered bookings
  double getTotalPendingAmount() {
    return filteredBookings.fold(
      0.0,
      (sum, booking) => sum + booking.pendingAmount,
    );
  }
}
