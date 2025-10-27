import 'package:customer/customer/screen/vehicledetails_screen.dart';
import 'package:customer/customer/service/availability/availability_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class VehicleAvailabilityController extends GetxController {
  var vehicles = <dynamic>[].obs;
  var isLoading = true.obs;

  Future<void> loadAvailability(
    DateTime date, {
    List<dynamic>? passedData,
  }) async {
    isLoading.value = true;
    vehicles.clear();

    List<dynamic> data = passedData ?? [];
    if (data.isEmpty) {
      try {
        final formattedDate = DateFormat('yyyy-MM-dd').format(date);
        final response = await AvailabilityService.checkAvailability(
          formattedDate,
        );
        if (response['success'] == true) {
          data = List<dynamic>.from(response['data'] ?? []);
          // Normalize booked_shifts to lowercase
          for (var vehicle in data) {
            if (vehicle['booked_shifts'] != null) {
              vehicle['booked_shifts'] = (vehicle['booked_shifts'] as List)
                  .map((shift) => shift.toString().toLowerCase())
                  .toList();
            }
          }
        } else {
          Get.snackbar(
            "Error",
            "Failed to load vehicle availability",
            backgroundColor: const Color(0xFFE53935),
            colorText: Colors.white,
            margin: const EdgeInsets.all(16),
            borderRadius: 12,
          );
        }
      } catch (e) {
        Get.snackbar(
          "Error",
          "Failed to load availability: $e",
          backgroundColor: const Color(0xFFE53935),
          colorText: Colors.white,
          margin: const EdgeInsets.all(16),
          borderRadius: 12,
        );
      }
    }

    vehicles.assignAll(data);
    isLoading.value = false;
  }

  bool isShiftAvailable(Map<String, dynamic> vehicle, String shift) {
    final bookedShifts = List<String>.from(vehicle['booked_shifts'] ?? []);
    final status = vehicle['availability_status']?.toLowerCase() ?? '';
    return status.contains('available') &&
        !bookedShifts.contains(shift.toLowerCase());
  }

  String getButtonText(Map<String, dynamic> vehicle, String shift) {
    return isShiftAvailable(vehicle, shift) ? 'Book' : 'Not Available';
  }
}

class VehicleAvailabilityScreen extends StatelessWidget {
  final DateTime selectedDate;
  final List<dynamic>? availabilityData;
  final VehicleAvailabilityController controller = Get.put(
    VehicleAvailabilityController(),
  );

  VehicleAvailabilityScreen({
    super.key,
    required this.selectedDate,
    this.availabilityData,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final formattedDate = DateFormat(
      'MMM dd, yyyy',
    ).format(selectedDate.toLocal());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadAvailability(selectedDate, passedData: availabilityData);
    });

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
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
          'Available Vehicles',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: screenWidth * 0.045,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: screenWidth * 0.05,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.035),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              elevation: 2,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.035,
                  vertical: screenWidth * 0.025,
                ),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey[850] : Colors.white,
                  borderRadius: BorderRadius.circular(10),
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
                ),
                child: Text(
                  'Date: $formattedDate',
                  style: GoogleFonts.poppins(
                    color: isDarkMode ? Colors.white70 : Colors.black87,
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            SizedBox(height: screenWidth * 0.025),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: const Color(0xFFE53935),
                      strokeWidth: 2.5,
                    ),
                  );
                }

                if (controller.vehicles.isEmpty) {
                  return Material(
                    elevation: 2,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(screenWidth * 0.035),
                      decoration: BoxDecoration(
                        color: isDarkMode ? Colors.grey[850] : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: isDarkMode
                              ? [
                                  Colors.grey[900]!.withOpacity(0.9),
                                  Colors.grey[850]!.withOpacity(0.8),
                                ]
                              : [
                                  Colors.white,
                                  Colors.grey[100]!.withOpacity(0.9),
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Text(
                        'No vehicles available for this date',
                        style: GoogleFonts.poppins(
                          color: isDarkMode ? Colors.white70 : Colors.grey[600],
                          fontSize: screenWidth * 0.035,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: screenWidth * 0.02),
                  itemCount: controller.vehicles.length,
                  itemBuilder: (context, index) {
                    final vehicle =
                        controller.vehicles[index] as Map<String, dynamic>;
                    final vehicleName = vehicle['name'] ?? 'Unknown Vehicle';

                    return Material(
                      elevation: 2,
                      borderRadius: BorderRadius.circular(10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.only(bottom: screenWidth * 0.025),
                        padding: EdgeInsets.all(screenWidth * 0.035),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.grey[850] : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          gradient: LinearGradient(
                            colors: isDarkMode
                                ? [
                                    Colors.grey[900]!.withOpacity(0.9),
                                    Colors.grey[850]!.withOpacity(0.8),
                                  ]
                                : [
                                    Colors.white,
                                    Colors.grey[100]!.withOpacity(0.9),
                                  ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: isDarkMode
                                ? Colors.white12
                                : Colors.grey[200]!,
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: screenWidth * 0.045,
                                  backgroundColor: const Color(
                                    0xFFE53935,
                                  ).withOpacity(0.15),
                                  child: Icon(
                                    Icons.directions_car,
                                    size: screenWidth * 0.045,
                                    color: isDarkMode
                                        ? Colors.white
                                        : const Color(0xFFE53935),
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.025),
                                Expanded(
                                  child: Text(
                                    vehicleName,
                                    style: GoogleFonts.poppins(
                                      color: isDarkMode
                                          ? Colors.white
                                          : Colors.black87,
                                      fontSize: screenWidth * 0.04,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: screenWidth * 0.035,
                                  color: isDarkMode
                                      ? Colors.white70
                                      : Colors.grey[600],
                                ),
                              ],
                            ),
                            SizedBox(height: screenWidth * 0.025),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildBookingButton(
                                    vehicle,
                                    'Day',
                                    screenWidth,
                                    screenHeight,
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.025),
                                Expanded(
                                  child: _buildBookingButton(
                                    vehicle,
                                    'Night',
                                    screenWidth,
                                    screenHeight,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingButton(
    Map<String, dynamic> vehicle,
    String timeSlot,
    double screenWidth,
    double screenHeight,
  ) {
    final isAvailable = controller.isShiftAvailable(vehicle, timeSlot);
    final buttonText = controller.getButtonText(vehicle, timeSlot);

    return SizedBox(
      height: screenHeight * 0.055,
      child: ElevatedButton(
        onPressed: isAvailable
            ? () {
                Get.to(
                  () => VehicleDetailsScreen(),
                  arguments: {
                    'vehicle_id': vehicle['vehicle_id'] ?? 0,
                    'vehicleName': vehicle['name'] ?? '',
                    'vehicleDescription': vehicle['description'] ?? '',
                    'timeSlot': timeSlot,
                    'selectedDate': selectedDate,
                    'prices': vehicle['prices'],
                  },
                );
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isAvailable
              ? const Color(0xFFE53935)
              : Colors.grey[400],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: isAvailable ? 2 : 0,
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
        ),
        child: Text(
          '$timeSlot - $buttonText',
          style: GoogleFonts.poppins(
            fontSize: screenWidth * 0.032,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
