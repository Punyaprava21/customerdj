import 'package:get/get.dart';

class NotificationController extends GetxController {
  var notifications = <Map<String, dynamic>>[].obs;

  Future<void> fetchNotifications() async {
    // Simulated API call
    await Future.delayed(const Duration(seconds: 1));
    notifications.assignAll([
      {
        'title': 'Booking Confirmed',
        'message': 'Your booking for Event A has been confirmed.',
        'type': 'Booking',
        'date': '2025-09-28 10:00',
        'read': false,
      },
      {
        'title': 'Payment Due',
        'message': 'Your payment of ₹500 is due for Event B.',
        'type': 'Payment',
        'date': '2025-09-27 15:30',
        'read': true,
      },
    ]);
  }

  void markAsRead(int index) {
    notifications[index]['read'] = true;
    notifications.refresh();
  }
}
