import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DateSelectionPrompt extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback? onDismiss;

  const DateSelectionPrompt({
    super.key,
    required this.isDarkMode,
    this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenWidth * 0.03,
      ),
      margin: EdgeInsets.only(bottom: screenWidth * 0.03),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFFE53935).withOpacity(0.9) : const Color(0xFFE53935).withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDarkMode ? const Color(0xFFE53935) : const Color(0xFFE53935).withOpacity(0.4),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isDarkMode ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today,
            size: screenWidth * 0.06,
            color: isDarkMode ? Colors.white : const Color(0xFFE53935),
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Text(
              'Please choose a date from the calendar to book a vehicle',
              style: GoogleFonts.poppins(
                fontSize: screenWidth * 0.04,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
          ),
          if (onDismiss != null)
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                size: screenWidth * 0.05,
                color: isDarkMode ? Colors.white70 : Colors.grey[600],
              ),
            ),
        ],
      ),
    );
  }
}