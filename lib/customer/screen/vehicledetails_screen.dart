import 'package:customer/customer/controller/vehicledetails_controller.dart';
import 'package:customer/customer/screen/vehicleavailbility_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class VehicleDetailsScreen extends StatelessWidget {
  const VehicleDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VehicleDetailsController());
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    final args = Get.arguments as Map<String, dynamic>? ?? {};
    final vehicleId = args['vehicle_id'] ?? 0;
    final vehicleName = args['vehicleName'] as String? ?? 'Vehicle';
    final selectedShift = (args['timeSlot'] as String? ?? 'day').toLowerCase();
    final displayShift = selectedShift.capitalizeFirst ?? 'Day';
    final selectedDate = args['selectedDate'] as DateTime? ?? DateTime.now();
    final prices = Map<String, dynamic>.from(args['prices'] ?? {});
    final formattedDate = DateFormat('MMM dd, yyyy').format(selectedDate);
    final fullAmount = (prices[selectedShift]?.toString() ?? '0').replaceAll(
      '.00',
      '',
    );
    controller.fullAmountController.text = fullAmount;

    final formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: isDarkMode
          ? const Color(0xFF121212)
          : const Color(0xFFF5F5F5),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDarkMode
                  ? [
                      const Color(0xFF1E1E1E),
                      const Color(0xFF121212),
                    ] // Dark mode gradient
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
                color: isDarkMode
                    ? Colors.black26
                    : Colors.grey.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        title: Text(
          'Booking Details',
          style: GoogleFonts.poppins(
            color: Colors.white, // White text for contrast with gradient
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Get.off(
              () => VehicleAvailabilityScreen(
                selectedDate: selectedDate,
                availabilityData: args['availabilityData'],
              ),
            );
          },
        ),
      ),
      body: Obx(
        () => Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? const Color(0xFF1C1C1C)
                        : const Color(0xFFFFFFFF), // Dark/light card
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: isDarkMode
                            ? Colors.black.withOpacity(0.2)
                            : Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildInfoField(
                        'Vehicle Name',
                        vehicleName,
                        Icons.directions_car,
                        isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildInfoField(
                        'Date',
                        formattedDate,
                        Icons.calendar_today,
                        isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildInfoField(
                        'Shift',
                        displayShift,
                        Icons.access_time,
                        isDarkMode,
                      ),
                      const SizedBox(height: 8),
                      _buildInfoField(
                        'Full Amount',
                        '₹$fullAmount',
                        Icons.account_balance_wallet,
                        isDarkMode,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const SizedBox(height: 10),
                _buildInputField(
                  controller: controller.startPlaceController,
                  label: 'Starting Place',
                  icon: Icons.location_on,
                  validator: controller.validateStartPlace,
                  isDarkMode: isDarkMode,
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  controller: controller.endPlaceController,
                  label: 'Ending Place',
                  icon: Icons.flag,
                  validator: controller.validateEndPlace,
                  isDarkMode: isDarkMode,
                ),
                const SizedBox(height: 14),
                _buildTimePickerField(
                  controller,
                  'Start Time',
                  true,
                  isDarkMode,
                ),
                const SizedBox(height: 14),
                _buildTimePickerField(
                  controller,
                  'End Time',
                  false,
                  isDarkMode,
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  controller: controller.advanceAmountController,
                  label: 'Advance Amount (₹)',
                  icon: Icons.payments,
                  keyboardType: TextInputType.number,
                  validator: controller.validateAdvanceAmount,
                  isDarkMode: isDarkMode,
                ),
                const SizedBox(height: 14),
                _buildInputField(
                  controller: controller.descriptionController,
                  label: 'Notes / Description',
                  icon: Icons.note_alt,
                  maxLines: 2,
                  isDarkMode: isDarkMode,
                ),
                const SizedBox(height: 26),
                Center(
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () {
                            if (formKey.currentState!.validate()) {
                              controller.initiateAndPay();
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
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
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Container(
                        height: 50,
                        alignment: Alignment.center,
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                'Pay & Confirm Booking',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoField(
    String label,
    String value,
    IconData icon,
    bool isDarkMode,
  ) {
    return TextFormField(
      readOnly: true,
      initialValue: value,
      style: TextStyle(
        color: isDarkMode
            ? Colors.white
            : const Color(0xFF333333), // White in dark, dark gray in light
        fontSize: 13.5,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDarkMode
              ? Colors.white70
              : const Color(0xFF666666), // White70 in dark, gray in light
          fontSize: 13,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFFFF5252),
          size: 19,
        ), // Red accent icon
        filled: true,
        fillColor: isDarkMode
            ? const Color(0xFF262626)
            : const Color(0xFFECECEC), // Dark/light fill
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
    required bool isDarkMode,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: TextStyle(
        color: isDarkMode
            ? Colors.white
            : const Color(0xFF333333), // White in dark, dark gray in light
        fontSize: 13.5,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
          color: isDarkMode
              ? Colors.white70
              : const Color(0xFF666666), // White70 in dark, gray in light
          fontSize: 13,
        ),
        prefixIcon: Icon(
          icon,
          color: const Color(0xFFFF5252),
          size: 19,
        ), // Red accent icon
        filled: true,
        fillColor: isDarkMode
            ? const Color(0xFF262626)
            : const Color(0xFFECECEC), // Dark/light fill
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      validator: validator,
    );
  }

  Widget _buildTimePickerField(
    VehicleDetailsController controller,
    String label,
    bool isStartTime,
    bool isDarkMode,
  ) {
    return GestureDetector(
      onTap: () async {
        final TimeOfDay? pickedTime = await showTimePicker(
          context: Get.context!,
          initialTime: isStartTime
              ? controller.startTime.value
              : controller.endTime.value,
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(alwaysUse24HourFormat: true),
              child: child!,
            );
          },
        );
        if (pickedTime != null) {
          controller.selectTime(isStartTime, pickedTime: pickedTime);
        }
      },
      child: AbsorbPointer(
        child: TextFormField(
          controller: TextEditingController(
            text: isStartTime
                ? DateFormat('HH:mm').format(
                    DateTime(
                      2023,
                      1,
                      1,
                      controller.startTime.value.hour,
                      controller.startTime.value.minute,
                    ),
                  )
                : DateFormat('HH:mm').format(
                    DateTime(
                      2023,
                      1,
                      1,
                      controller.endTime.value.hour,
                      controller.endTime.value.minute,
                    ),
                  ),
          ),
          style: TextStyle(
            color: isDarkMode
                ? Colors.white
                : const Color(0xFF333333), // White in dark, dark gray in light
            fontSize: 13.5,
          ),
          decoration: InputDecoration(
            labelText: label,
            labelStyle: TextStyle(
              color: isDarkMode
                  ? Colors.white70
                  : const Color(0xFF666666), // White70 in dark, gray in light
              fontSize: 13,
            ),
            prefixIcon: const Icon(
              Icons.access_time,
              color: Color(0xFFFF5252), // Red accent icon
              size: 19,
            ),
            filled: true,
            fillColor: isDarkMode
                ? const Color(0xFF262626)
                : const Color(0xFFECECEC), // Dark/light fill
            contentPadding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}
