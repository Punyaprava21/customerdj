
class Payment {
  final int transactionId;
  final String transactionNo;
  final String bookingId;
  final String vehicleName;
  final double amount;
  final String paymentMethod;
  final String type;
  final String status;
  final String createdAt;

  Payment({
    required this.transactionId,
    required this.transactionNo,
    required this.bookingId,
    required this.vehicleName,
    required this.amount,
    required this.paymentMethod,
    required this.type,
    required this.status,
    required this.createdAt,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      transactionId: json['transaction_id'] as int? ?? 0,
      transactionNo: json['transaction_no'] as String? ?? '',
      bookingId: json['booking_id'] as String? ?? '',
      vehicleName: json['vehicle_name'] as String? ?? '',
      amount: double.tryParse(json['amount'] as String? ?? '0.0') ?? 0.0,
      paymentMethod: json['payment_method'] as String? ?? '',
      type: json['type'] as String? ?? '',
      status: json['status'] as String? ?? 'Pending',
      createdAt: json['created_at'] as String? ?? '',
    );
  }
}