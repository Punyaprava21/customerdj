import 'package:customer/customer/screen/notification_screen.dart';
import 'package:customer/customer/screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:customer/customer/controller/payment_controller.dart';
import 'package:intl/intl.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  Color get accent => const Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF5F5F5), 
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [
                      const Color(0xFF1E1E1E),
                      const Color(0xFF121212),
                    ] // Dark mode unchanged
                  : [
                      const Color(0xFFE53935),
                      const Color(0xFFB71C1C),
                    ], // Light mode red gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black26
                    : Colors.grey.withOpacity(0.3), // Light mode shadow
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        leadingWidth: screenWidth * 0.68,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.to(() => const ProfileScreen()),
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: isDark
                      ? Colors.white.withOpacity(0.12)
                      : Colors.grey[200], // Light mode: subtle gray
                  child: Icon(
                    Icons.person,
                    color: isDark
                        ? Colors.white
                        : const Color(0xFF333333), // Light mode: dark gray
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Obx(
                () => Expanded(
                  child: Text(
                    'Hi, ${controller.customerName.value}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.white, // White for AppBar contrast
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_rounded,
              color: Colors.white,
              size: 22,
            ),
            onPressed: () => Get.to(() => const NotificationScreen()),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(child: CircularProgressIndicator(color: accent));
          }

          final payments = controller.payments;
          return RefreshIndicator(
            onRefresh: () => controller.fetchPayments(),
            color: accent,
            child: payments.isEmpty
                ? _EmptyPayments(
                    isDark: isDark,
                    accent: accent,
                    screenWidth: screenWidth,
                  )
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                      vertical: 20,
                    ),
                    itemCount: payments.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final p = payments[index];
                      return _PaymentCard(
                        transactionNo: p['transaction_no'] ?? '',
                        title: p['vehicle_name'] ?? 'DJ Service',
                        paymentMethod: p['payment_method'] ?? '',
                        date: _formatDate(p['date'] ?? ''),
                        amount: (p['amount'] as num?)?.toDouble() ?? 0.0,
                        status: p['status'] ?? '',
                        id: p['id']?.toString() ?? '',
                        isPending: (p['status'] ?? '').toLowerCase() == '',
                        statusColor: _getStatusColor(p['status'] ?? ''),
                        isDark: isDark,
                        accent: accent,
                        onPayNow: (p['status'] ?? '').toLowerCase() == ''
                            ? () => _showPaymentOptions(
                                context,
                                controller,
                                index,
                              )
                            : null,
                        screenWidth: screenWidth,
                        screenHeight: screenHeight,
                      );
                    },
                  ),
          );
        }),
      ),
    );
  }

  String _formatDate(String date) {
    if (date.isEmpty) return '';
    try {
      final parsedDate = DateTime.parse(date);
      return DateFormat('d MMM yyyy, h:mm a').format(parsedDate);
    } catch (e) {
      return date;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFF57C00);
      case 'completed':
        return const Color(0xFF2E7D32);
      case 'failed':
        return Colors.red;
      case 'refunded':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  void _showPaymentOptions(
    BuildContext context,
    PaymentController controller,
    int index,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF1A1A1A)
          : const Color(0xFFF5F5F5), // Light mode matches background
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Get.back(),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: accent,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final String transactionNo, title, date, status, paymentMethod, id;
  final double amount, screenWidth, screenHeight;
  final bool isPending, isDark;
  final Color statusColor, accent;
  final VoidCallback? onPayNow;

  const _PaymentCard({
    required this.transactionNo,
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.paymentMethod,
    required this.id,
    required this.isPending,
    required this.statusColor,
    required this.isDark,
    required this.accent,
    required this.onPayNow,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: isDark ? null : const Color(0xFFFFFFFF), // Light mode: white
        gradient: isDark
            ? LinearGradient(
                colors: [const Color(0xFF2A2A2A), const Color(0xFF1F1F1F)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null, // No gradient in light mode
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.15)
                : Colors.grey.withOpacity(0.2), // Light mode shadow
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
        border: Border.all(
          color: isDark
              ? accent.withOpacity(0.15)
              : Colors.grey[200]!, // Light mode: subtle gray
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transaction No: $transactionNo',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: isDark
                  ? Colors.white
                  : const Color(0xFF333333), // Light mode: dark gray
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Vehicle Name: $title',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: isDark
                  ? Colors.white
                  : const Color(0xFF333333), // Light mode: dark gray
            ),
          ),
          Text(
            'Payment Method: $paymentMethod',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: isDark
                  ? Colors.white
                  : const Color(0xFF333333), // Light mode: dark gray
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Amount: ₹${amount.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: isDark
                      ? Colors.white
                      : const Color(0xFF333333), // Light mode: dark gray
                ),
              ),
              // Container(
              //   padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              //   decoration: BoxDecoration(
              //     color: statusColor.withOpacity(0.15),
              //     borderRadius: BorderRadius.circular(14),
              //   ),
              //   child: Text(
              //     status,
              //     style: GoogleFonts.poppins(
              //       fontSize: 11,
              //       fontWeight: FontWeight.w600,
              //       color: statusColor,
              //     ),
              //   ),
              // ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Date: $date',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isDark
                  ? Colors.grey
                  : const Color(0xFF666666), // Light mode: lighter gray
            ),
          ),
          if (isPending)
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: onPayNow,
                child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFF5252),
                        const Color(0xFFE53935),
                      ], // Red gradient
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Pay Now',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyPayments extends StatelessWidget {
  const _EmptyPayments({
    required this.isDark,
    required this.accent,
    required this.screenWidth,
  });

  final bool isDark;
  final Color accent;
  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PaymentController>();
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.05,
        vertical: 24,
      ),
      children: [
        SizedBox(height: screenWidth * 0.1),
        Icon(
          Icons.account_balance_wallet_outlined,
          size: screenWidth * 0.18,
          color: isDark ? Colors.grey[500] : accent, // Light mode: red accent
        ),
        const SizedBox(height: 12),
        Text(
          'No Payments Found',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark
                ? Colors.white
                : const Color(0xFF333333), // Light mode: dark gray
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Pull down to refresh or make a booking to see payments here.',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: isDark
                ? Colors.grey[600]
                : const Color(0xFF666666), // Light mode: lighter gray
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: ElevatedButton(
            onPressed: () => controller.fetchPayments(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Ink(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFF5252),
                    Color(0xFFE53935),
                  ], // Red gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Text(
                  'Retry',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
