import 'package:customer/customer/screen/mybooking_screen.dart';
import 'package:customer/customer/service/bookinginitiate/bookinginitiate_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class VehicleDetailsController extends GetxController {
  // ---------- Text Editing Controllers ----------
  final startPlaceController = TextEditingController();
  final endPlaceController = TextEditingController();
  final advanceAmountController = TextEditingController();
  final fullAmountController = TextEditingController();
  final descriptionController = TextEditingController();

  // ---------- Reactive Variables ----------
  // var startTime = TimeOfDay.now().obs;
  // var endTime = TimeOfDay.now().obs;
  var isLoading = false.obs;

  late Razorpay razorpay;

  // ---------- Validators ----------
  String? validateStartPlace(String? value) =>
      value?.isEmpty ?? true ? 'Please enter starting place' : null;

  String? validateEndPlace(String? value) =>
      value?.isEmpty ?? true ? 'Please enter ending place' : null;

  String? validateAdvanceAmount(String? value) =>
      value?.isEmpty ?? true ? 'Please enter advance amount' : null;

  String? validateFullAmount(String? value) =>
      value?.isEmpty ?? true ? 'Please enter full amount' : null;

  // ---------- Time Picker ----------
  // Future<void> selectTime(bool isStartTime) async {
  //   final pickedTime = await showTimePicker(
  //     context: Get.context!,
  //     initialTime: TimeOfDay.now(),
  //   );
  //   if (pickedTime != null) {
  //     if (isStartTime) {
  //       startTime.value = pickedTime;
  //     } else {
  //       endTime.value = pickedTime;
  //     }
  //   }
  // }

  // var startTime = TimeOfDay.now().obs;
  // var endTime = TimeOfDay.now().obs;

  var startTime = TimeOfDay(
    hour: 0,
    minute: 0,
  ).obs; // Placeholder, won't display
  var endTime = TimeOfDay(hour: 0, minute: 0).obs;

  var startTimeString = ''.obs;
  var endTimeString = ''.obs;

  void selectTime(bool isStartTime, {required TimeOfDay pickedTime}) {
    if (isStartTime) {
      startTime.value = pickedTime;
    } else {
      endTime.value = pickedTime;
    }
  }

  // ---------- Razorpay Setup ----------
  @override
  void onInit() {
    super.onInit();
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  // void _handlePaymentSuccess(PaymentSuccessResponse response) {
  //   Get.snackbar(
  //     'Payment Successful',
  //     'Payment ID: ${response.paymentId}',
  //     backgroundColor: Colors.green,
  //     colorText: Colors.white,
  //   );
  //   // TODO: Call API to confirm booking payment if required
  // }

  void _handlePaymentError(PaymentFailureResponse response) {
    Get.snackbar(
      'Payment Failed',
      response.message ?? 'Something went wrong!',
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
    );
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    Get.snackbar(
      'External Wallet',
      response.walletName ?? '',
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );
  }

  Future<void> _handlePaymentSuccess(PaymentSuccessResponse response) async {
    // Show Snackbar
    Get.snackbar(
      'Payment Successful',
      'Payment ID: ${response.paymentId}',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    Future.delayed(const Duration(seconds: 1), () {
      Get.to(
        () => MyBookingsScreen(),
      ); // Make sure route exists in your GetX routes
    });
    // Debug print to console
    debugPrint('==============================');
    debugPrint('Payment Successful!');
    debugPrint('Payment ID: ${response.paymentId}');
    debugPrint('Order ID  : ${response.orderId}');
    debugPrint('Signature : ${response.signature}');
    debugPrint('==============================');
    try {
      final verificationResponse = await BookingInitiateService.verifyPayment(
        paymentId: response.paymentId!,
        orderId: response.orderId!,
        signature: response.signature!,
      );

      if (verificationResponse['success'] == true) {
        Get.snackbar(
          'Booking Confirmed',
          'Payment verified successfully!',
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          'Verification Failed',
          verificationResponse['message'] ?? 'Payment verification failed',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Error verifying payment: $e');
      Get.snackbar(
        'Error',
        'Payment verification failed. Please try again.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
    // TODO: Send paymentId, orderId, signature to your backend for verification
  }

  // ---------- Booking Initiation ----------
  Future<void> initiateAndPay() async {
    final errors = <String>[];

    if (startPlaceController.text.isEmpty) errors.add('Starting Place');
    if (endPlaceController.text.isEmpty) errors.add('Ending Place');
    if (advanceAmountController.text.isEmpty) errors.add('Advance Amount');
    if (fullAmountController.text.isEmpty) errors.add('Full Amount');

    if (errors.isNotEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please fill: ${errors.join(', ')}',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;

    try {
      final args = Get.arguments as Map<String, dynamic>? ?? {};
      final selectedDate = args['selectedDate'] as DateTime? ?? DateTime.now();
      final shift = args['selectedShift'] as String? ?? 'day';

      final bookingData = {
        "vehicle_id": args['vehicle_id'] ?? 1,
        "date": DateFormat('yyyy-MM-dd').format(selectedDate),
        "shift": shift.toLowerCase(),
        "starting_place": startPlaceController.text,
        "ending_place": endPlaceController.text,
        "start_time": startTime.value.format(Get.context!),
        "end_time": endTime.value.format(Get.context!),
        "full_amount": int.parse(fullAmountController.text),
        "advance_amount": int.parse(advanceAmountController.text),
        "description": descriptionController.text,
      };

      final response = await BookingInitiateService.initiateBooking(
        bookingData,
      );

      if (response['success'] == true) {
        final data = response['data'];
        final orderId = data['order_id'];
        final key = data['key'];
        final amount = int.parse(advanceAmountController.text);

        _openRazorpay(key, orderId, amount);
      } else {
        Get.snackbar(
          'Error',
          response['message'] ?? 'Booking failed, please try again',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Booking initiation failed: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void _openRazorpay(String key, String orderId, int amount) {
    var options = {
      'key': key,
      'amount': amount * 100, // amount in paise
      'name': 'Daily DJ Booking',
      'description': 'Advance Payment for Booking',
      'order_id': orderId,
      'prefill': {'contact': '9999999999', 'email': 'customer@example.com'},
      'theme': {'color': '#E53935'},
    };

    try {
      razorpay.open(options);
    } catch (e) {
      debugPrint('Razorpay Error: $e');
    }
  }

  // ---------- Clean-up ----------
  @override
  void onClose() {
    razorpay.clear();
    startPlaceController.dispose();
    endPlaceController.dispose();
    advanceAmountController.dispose();
    fullAmountController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
