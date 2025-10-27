import 'package:customer/customer/service/recentactivitiesservice/recentactivities_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ActivityDetailsScreen extends StatelessWidget {
  const ActivityDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Activity activity = Get.arguments;
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final dateFormat = DateFormat('dd MMM yyyy, HH:mm');
    final createdAt = DateTime.tryParse(activity.createdAt) ?? DateTime.now();

    // Attempt to parse booking ID and order ID from activity_name
    String? bookingId;
    String? orderId;
    final regExp = RegExp(
      r'Confirmed booking ID (\d+) via Razorpay payment \(Order: ([^)]+)\)',
    );
    final match = regExp.firstMatch(activity.activityName);
    if (match != null) {
      bookingId = match.group(1);
      orderId = match.group(2);
    }

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDarkMode
                  ? [const Color(0xFF1E1E1E), const Color(0xFF121212)]
                  : [const Color(0xFFE53935), const Color(0xFFB71C1C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
          ),
        ),
        title: Text(
          'Activity Details',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF1C1C1C) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow('Activity', activity.activityName, isDarkMode),
                const SizedBox(height: 12),
                _buildDetailRow(
                  'Date & Time',
                  dateFormat.format(createdAt),
                  isDarkMode,
                ),
                const SizedBox(height: 12),
                _buildDetailRow(
                  'Activity ID',
                  activity.id.toString(),
                  isDarkMode,
                ),
                if (bookingId != null) ...[
                  const SizedBox(height: 12),
                  _buildDetailRow('Booking ID', bookingId, isDarkMode),
                ],
                if (orderId != null) ...[
                  const SizedBox(height: 12),
                  _buildDetailRow('Order ID', orderId, isDarkMode),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isDarkMode) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label:',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDarkMode ? Colors.white70 : Colors.grey[600],
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}
