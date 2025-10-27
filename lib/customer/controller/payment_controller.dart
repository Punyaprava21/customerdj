import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:customer/customer/service/paymentgetservice/paymentgetservice.dart';
import 'package:customer/customer/service/token_helper.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class PaymentController extends GetxController {
  var payments = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;
  var customerName = 'Guest'.obs;
  final Paymentgetservice _paymentService = Paymentgetservice();

  @override
  void onInit() {
    super.onInit();
    fetchPayments();
  }

  Future<void> fetchPayments({
    String? date,
    String? status,
    String? customerId,
  }) async {
    try {
      isLoading.value = true;
      final token = await TokenHelper.getToken();
      if (token == null || token.isEmpty) {
        throw Exception("Authentication token is missing or invalid");
      }

      // Fetch customer name
      final customerResponse = await http.get(
        Uri.parse('https://admin.bhadraneemusic.com/api/customer/payments'),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (customerResponse.statusCode == 200) {
        final responseData = json.decode(customerResponse.body);
        customerName.value = responseData['customer']['name'] ?? 'Guest';
      } else {
        customerName.value = 'Guest';
      }

      // Fetch payments
      final paymentsList = await _paymentService.getPayments(
        date: date,
        status: status,
        customerId: customerId,
      );

      payments.assignAll(
        paymentsList
            .map(
              (payment) => {
                'id': payment.transactionId.toString(),
                'transaction_no': payment.transactionNo,
                'vehicle_name': payment.vehicleName.isNotEmpty
                    ? payment.vehicleName
                    : 'DJ Service',
                'amount': payment.amount,
                'payment_method': payment.paymentMethod,
                'date': payment.createdAt,
                'status': payment.status.isNotEmpty
                    ? payment.status
                    : 'Pending',
              },
            )
            .toList(),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch payments: $e',
        backgroundColor: const Color(0xFFE53935),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void initiatePayment(int index, {required String method}) {
    final payment = payments[index];
    Get.snackbar(
      'Payment',
      'Processing ${method} payment for ${payment['title']}',
      backgroundColor: const Color(0xFFE53935),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
    // Simulate payment processing (replace with actual payment gateway integration)
    payments[index]['status'] = 'Completed';
    payments.refresh();
  }
}
