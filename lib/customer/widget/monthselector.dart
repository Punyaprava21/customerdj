import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:customer/customer/controller/customerdashboard_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class MonthSelector extends StatelessWidget {
  final bool isDarkMode;
  final CustomerDashboardController controller;

  const MonthSelector({
    super.key,
    required this.isDarkMode,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Obx(() {
      // Ensure the dropdown value matches one of the available months
      final currentFocusedMonth = DateTime(
        controller.focusedDate.value.year,
        controller.focusedDate.value.month,
        1,
      );
      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.03,
          vertical: screenWidth * 0.015,
        ),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[800] : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isDarkMode ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        child: DropdownButton<DateTime>(
          value: controller.availableMonths.contains(currentFocusedMonth)
              ? currentFocusedMonth
              : controller.availableMonths.first,
          underline: const SizedBox(),
          isDense: true,
          items: controller.availableMonths.map((month) {
            return DropdownMenuItem<DateTime>(
              value: month,
              child: Text(
                DateFormat('MMMM yyyy').format(month),
                style: GoogleFonts.poppins(
                  fontSize: screenWidth * 0.035,
                  fontWeight: FontWeight.w500,
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
              ),
            );
          }).toList(),
          onChanged: (DateTime? newMonth) {
            if (newMonth != null) {
              controller.jumpToMonth(newMonth);
            }
          },
          icon: Icon(
            Icons.arrow_drop_down,
            color: isDarkMode ? Colors.white70 : const Color(0xFFE53935),
            size: screenWidth * 0.06,
          ),
        ),
      );
    });
  }
}