import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CalendarPrompt extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onDismiss;

  const CalendarPrompt({
    super.key,
    required this.isDarkMode,
    required this.onDismiss,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenWidth * 0.02,
      ),
      margin: EdgeInsets.only(bottom: screenWidth * 0.03),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.redAccent.withOpacity(0.9)
            : Colors.redAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isDarkMode
              ? Colors.redAccent
              : Colors.redAccent.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today,
            size: screenWidth * 0.05,
            color: isDarkMode ? Colors.white : Colors.redAccent,
          ),
          SizedBox(width: screenWidth * 0.02),
          Expanded(
            child: Text(
              'Tap a date to book your vehicle (up to 3 months ahead)!',
              style: GoogleFonts.poppins(
                fontSize: screenWidth * 0.035,
                fontWeight: FontWeight.w500,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: Icon(
              Icons.close,
              size: screenWidth * 0.045,
              color: isDarkMode ? Colors.white70 : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
