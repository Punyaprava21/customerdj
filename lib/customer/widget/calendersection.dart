import 'package:customer/customer/screen/vehicleavailbility_screen.dart';
import 'package:customer/customer/service/availability/availability_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:table_calendar/table_calendar.dart';
import '../controller/customerdashboard_controller.dart';

class CalendarSection extends StatelessWidget {
  final ThemeData theme;
  final bool isDarkMode;
  final CustomerDashboardController controller;

  const CalendarSection({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // Auto-dismiss calendar prompt after 5 seconds (retained from original)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 5), () {
        if (controller.showCalendarPrompt.value) {
          controller.showCalendarPrompt.value = false;
        }
      });
    });

    return Obx(() {
      return Container(
        padding: EdgeInsets.all(screenWidth * 0.04),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[900] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            if (!isDarkMode)
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Booking Calendar',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black,
                    fontSize: screenWidth * 0.045,
                  ),
                ),
                //  MonthSelector(isDarkMode: isDarkMode, controller: controller),
              ],
            ),
            SizedBox(height: screenWidth * 0.03),
            // Enhanced instructional message
            if (controller.selectedDate.value == null)
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04,
                  vertical: screenWidth * 0.025,
                ),
                margin: EdgeInsets.only(bottom: screenWidth * 0.03),
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? Colors.grey[800]?.withOpacity(0.6)
                      : Colors.redAccent.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isDarkMode ? Colors.white38 : Colors.redAccent,
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: isDarkMode ? Colors.white70 : Colors.redAccent,
                      size: screenWidth * 0.05,
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Expanded(
                      child: Text(
                        'Please select a date to check vehicle availability.',
                        style: TextStyle(
                          fontSize: screenWidth * 0.038,
                          fontWeight: FontWeight.w500,
                          color: isDarkMode ? Colors.white70 : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            TableCalendar(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2026, 12, 31),
              focusedDay: controller.focusedDate.value,
              selectedDayPredicate: (day) =>
                  isSameDay(controller.selectedDate.value, day),

              onDaySelected: (selectedDay, focusedDay) async {
                // If user selects the same date again, do something (e.g., show message)
                if (isSameDay(controller.selectedDate.value, selectedDay)) {
                  Get.snackbar(
                    "Already Selected",
                    "You’ve already selected this date.",
                    backgroundColor: Colors.orangeAccent,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(12),
                    duration: const Duration(seconds: 2),
                  );
                  return; // stop further processing
                }

                controller.setSelectedDate(selectedDay);
                controller.focusedDate.value = focusedDay;

                // Prevent selecting past dates
                final now = DateTime.now();
                final selectedOnlyDate = DateTime(
                  selectedDay.year,
                  selectedDay.month,
                  selectedDay.day,
                );
                final todayOnlyDate = DateTime(now.year, now.month, now.day);

                if (selectedOnlyDate.isBefore(todayOnlyDate)) {
                  Get.snackbar(
                    "Invalid Date",
                    "Please select today or a future date.",
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(12),
                    duration: const Duration(seconds: 3),
                  );
                  return;
                }

                final formattedDate =
                    "${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')}";

                try {
                  debugPrint("🚀 Fetching availability for: $formattedDate");
                  final response = await AvailabilityService.checkAvailability(
                    formattedDate,
                  );
                  debugPrint("📥 Full API Response: $response");

                  if (response['success'] == true) {
                    final vehicles = response['data'] as List<dynamic>;
                    debugPrint(
                      "✅ Fetched ${vehicles.length} vehicles for $formattedDate",
                    );

                    Get.to(
                      () => VehicleAvailabilityScreen(
                        selectedDate: selectedDay,
                        availabilityData: vehicles,
                      ),
                    );
                  } else {
                    final errorMsg =
                        response['message'] ?? "Failed to fetch availability";
                    debugPrint("⚠️ API Success=false: $errorMsg");
                    Get.snackbar(
                      "Error",
                      errorMsg,
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                    );
                  }
                } catch (e) {
                  debugPrint("❌ Fetch availability failed: $e");
                  Get.snackbar(
                    "Error",
                    "Could not load availability. Please try again.",
                    backgroundColor: Colors.redAccent,
                    colorText: Colors.white,
                  );
                }
              },

              calendarFormat: CalendarFormat.month,
              rowHeight: screenWidth * 0.1,
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: screenWidth * 0.035,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                leftChevronIcon: Icon(
                  Icons.chevron_left,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                  size: screenWidth * 0.06,
                ),
                rightChevronIcon: Icon(
                  Icons.chevron_right,
                  color: isDarkMode ? Colors.white70 : Colors.black54,
                  size: screenWidth * 0.06,
                ),
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: const Color(0xFFE53935).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                selectedDecoration: const BoxDecoration(
                  color: Color(0xFFE53935),
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                weekendTextStyle: const TextStyle(color: Color(0xFFE53935)),
                defaultTextStyle: TextStyle(
                  color: isDarkMode ? Colors.white70 : Colors.black87,
                ),
                outsideTextStyle: TextStyle(
                  color: isDarkMode ? Colors.white38 : Colors.grey[400],
                ),
              ),
              onPageChanged: (focusedDay) {
                controller.jumpToMonth(focusedDay);
              },
            ),
            SizedBox(height: screenWidth * 0.04),
          ],
        ),
      );
    });
  }
}
