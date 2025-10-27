import 'package:customer/customer/controller/customerdashboard_controller.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkvehicleavailbility extends StatelessWidget {
  final ThemeData theme;
  final bool isDarkMode;
  final CustomerDashboardController controller;

  const Checkvehicleavailbility({
    super.key,
    required this.theme,
    required this.isDarkMode,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Check Vehicle Availability',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Date Picker
              Expanded(
                child: GestureDetector(
                  onTap: () async {
                    DateTime? pickedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      builder: (context, child) {
                        return Theme(
                          data: ThemeData.dark().copyWith(
                            colorScheme: const ColorScheme.dark(
                              primary: Color(0xFFE53935),
                              onPrimary: Colors.white,
                              surface: Color(0xFF1A1A1A),
                              onSurface: Colors.white,
                            ),
                            dialogBackgroundColor: const Color(0xFF1A1A1A),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (pickedDate != null) {
                      controller.setSelectedDate(pickedDate);
                    }
                  },
                  child: Obx(
                    () => Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[600]!),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      // child: Text(
                      //   controller.selectedDate.value.isEmpty
                      //       ? 'Select Date'
                      //       : controller.selectedDate.value,
                      //   style: TextStyle(
                      //     fontSize: 14,
                      //     color: Colors.grey[400],
                      //   ),
                      // ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Shift Selection
              Expanded(
                child: Obx(
                  () => DropdownButtonFormField<String>(
                    value: controller.selectedShift.value.isEmpty
                        ? null
                        : controller.selectedShift.value,
                    hint: Text(
                      'Select Shift',
                      style: TextStyle(color: Colors.grey[400]),
                    ),
                    items: ['Morning', 'Afternoon', 'Evening']
                        .map(
                          (shift) => DropdownMenuItem(
                            value: shift,
                            child: Text(
                              shift,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        controller.setSelectedShift(value);
                      }
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey[600]!),
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                    ),
                    dropdownColor: const Color(0xFF1A1A1A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Check Availability Button
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                //   if (controller.selectedDate.value.isNotEmpty &&
                //       controller.selectedShift.value.isNotEmpty) {
                //     Get.to(() => VehicleAvailabilityScreen(
                //           selectedDate: controller.selectedDate.value,
                //           selectedShift: controller.selectedShift.value,
                //         ));
                //   } else {
                //     Get.snackbar(
                //       'Error',
                //       'Please select both date and shift.',
                //       backgroundColor: Colors.red,
                //       colorText: Colors.white,
                //     );
                //   }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE53935),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
              child: const Text(
                'Check Availability',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
