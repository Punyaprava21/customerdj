import 'package:customer/customer/controller/customerdashboard_controller.dart';
import 'package:customer/customer/screen/mybooking_screen.dart';
import 'package:customer/customer/screen/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class QuickActionsSection extends StatelessWidget {
  final ThemeData theme;
  final bool isDarkMode;
  final CustomerDashboardController controller;

  const QuickActionsSection({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: screenWidth * 0.02),
          child: Text(
            'Quick Actions',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w600,
              fontSize: screenWidth * 0.045,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
        ),
        SizedBox(height: screenWidth * 0.03),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: screenWidth * 0.38),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: 2,
            itemBuilder: (context, index) {
              final actions = [
                {'title': 'My Bookings', 'icon': Icons.event},
                {'title': 'Payments', 'icon': Icons.payment},
                // {'title': 'Invoices', 'icon': Icons.receipt},
              ];
              final action = actions[index];
              return Padding(
                padding: EdgeInsets.only(right: screenWidth * 0.03, bottom: 8),
                child: _buildActionCard(
                  title: action['title'] as String,
                  icon: action['icon'] as IconData,
                  color: const Color(0xFFE53935),
                  index: index,
                  screenWidth: screenWidth,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required String title,
    required IconData icon,
    required Color color,
    required int index,
    required double screenWidth,
  }) {
    return GestureDetector(
      onTap: () {
        switch (title) {
          case 'My Bookings':
            Get.to(() => MyBookingsScreen());
            break;
          case 'Payments':
            Get.to(() => PaymentsScreen());
            break;
          // case 'Invoices':
          //   Get.to(() => InvoiceScreen());

          default:
            Get.snackbar(
              'Coming Soon',
              '$title feature is under development',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: color,
              colorText: Colors.white,
              margin: EdgeInsets.all(screenWidth * 0.04),
              borderRadius: 12,
            );
        }
      },
      child: AnimatedScale(
        scale: 1.0,
        duration: const Duration(milliseconds: 200),
        child: Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: screenWidth * 0.45 + (index % 2 * 5), // increased width
            height: screenWidth * 0.28, // reduced height
            padding: EdgeInsets.all(screenWidth * 0.03),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[850] : Colors.white,
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: isDarkMode
                    ? [
                        Colors.grey[900]!.withOpacity(0.9),
                        Colors.grey[850]!.withOpacity(0.8),
                      ]
                    : [Colors.white, Colors.grey[100]!.withOpacity(0.9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: isDarkMode
                      ? Colors.black26
                      : Colors.grey.withOpacity(0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: screenWidth * 0.06,
                  backgroundColor: color.withOpacity(0.15),
                  child: Icon(icon, size: screenWidth * 0.06, color: color),
                ),
                SizedBox(height: screenWidth * 0.02),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
