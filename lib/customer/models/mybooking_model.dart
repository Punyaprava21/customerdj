class Booking {
  final int id;
  final String vehicleId;
  final String date;
  final String shift;
  final String startingPlace;
  final String endingPlace;
  final String startTime;
  final String endTime;
  final double fullAmount;
  final double advanceAmount;
  final double pendingAmount;
  final String description;
  final String status;
  final String paymentStatus;
  final String? customerId;
  final Vehicle vehicle;
  final Invoice? invoice; // Changed to nullable
  final List<dynamic> transactions;

  Booking({
    required this.id,
    required this.vehicleId,
    required this.date,
    required this.shift,
    required this.startingPlace,
    required this.endingPlace,
    required this.startTime,
    required this.endTime,
    required this.fullAmount,
    required this.advanceAmount,
    required this.pendingAmount,
    required this.description,
    required this.status,
    required this.paymentStatus,
    this.customerId,
    required this.vehicle,
    this.invoice, // Updated to nullable
    required this.transactions,
  });
factory Booking.fromJson(Map<String, dynamic> json) {
  print('Parsing Booking JSON: $json');
  try {
    return Booking(
      id: json['id'] is int ? json['id'] : int.parse(json['id']?.toString() ?? '0'),
      vehicleId: json['vehicle_id']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      shift: json['shift']?.toString() ?? '',
      startingPlace: json['starting_place']?.toString() ?? '',
      endingPlace: json['ending_place']?.toString() ?? '',
      startTime: json['start_time']?.toString() ?? '',
      endTime: json['end_time']?.toString() ?? '',
      fullAmount: double.tryParse(json['full_amount']?.toString() ?? '0.0') ?? 0.0,
      advanceAmount: double.tryParse(json['advance_amount']?.toString() ?? '0.0') ?? 0.0,
      pendingAmount: double.tryParse(json['pending_amount']?.toString() ?? '0.0') ?? 0.0,
      description: json['description']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
      paymentStatus: json['payment_status']?.toString() ?? '',
      customerId: json['customer_id']?.toString(),
      vehicle: Vehicle.fromJson(json['vehicle'] is Map ? json['vehicle'] : {}),
      invoice: json['invoice'] is Map ? Invoice.fromJson(json['invoice']) : null,
      transactions: json['transactions'] is List ? json['transactions'] : [],
    );
  } catch (e) {
    print('Error parsing Booking: $e');
    rethrow;
  }
}
}
class Vehicle {
  final int id;
  final String name;
  final String type;
  final double priceDay;
  final double priceNight;
  final String details;
  final String status;

  Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.priceDay,
    required this.priceNight,
    required this.details,
    required this.status,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'] is int ? json['id'] : int.parse(json['id']?.toString() ?? '0'),
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      priceDay: double.tryParse(json['price_day']?.toString() ?? '0.0') ?? 0.0,
      priceNight: double.tryParse(json['price_night']?.toString() ?? '0.0') ?? 0.0,
      details: json['details']?.toString() ?? '', // Handle null
      status: json['status']?.toString() ?? '',
    );
  }
}
class Invoice {
  final int id;
  final String invoiceNo;
  final String bookingId;
  final String issueDate;
  final String status;

  Invoice({
    required this.id,
    required this.invoiceNo,
    required this.bookingId,
    required this.issueDate,
    required this.status,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'] is int ? json['id'] : int.parse(json['id']?.toString() ?? '0'),
      invoiceNo: json['invoice_no']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      issueDate: json['issue_date']?.toString() ?? '',
      status: json['status']?.toString() ?? '',
    );
  }
}

class Transaction {
  final int id;
  final String transactionNo;
  final String bookingId;
  final String? invoiceId;
  final double amount;
  final String paymentMethod;
  final String type;
  final String? paymentStatus;
  final String? status;

  Transaction({
    required this.id,
    required this.transactionNo,
    required this.bookingId,
    this.invoiceId,
    required this.amount,
    required this.paymentMethod,
    required this.type,
    this.paymentStatus,
    this.status,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] is int ? json['id'] : int.parse(json['id']?.toString() ?? '0'),
      transactionNo: json['transaction_no']?.toString() ?? '',
      bookingId: json['booking_id']?.toString() ?? '',
      invoiceId: json['invoice_id']?.toString(),
      amount: double.tryParse(json['amount']?.toString() ?? '0.0') ?? 0.0,
      paymentMethod: json['payment_method']?.toString() ?? '',
      type: json['type']?.toString() ?? '',
      paymentStatus: json['payment_status']?.toString(),
      status: json['status']?.toString(),
    );
  }
}