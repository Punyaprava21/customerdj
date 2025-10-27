import 'package:customer/customer/controller/customerdashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class BookDJScreen extends StatelessWidget {
  final CustomerDashboardController controller = Get.put(CustomerDashboardController());

  BookDJScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[100],
      appBar: _buildAppBar(isDarkMode),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Select Date', isDarkMode),
              const SizedBox(height: 16),
              _buildDatePicker(context, isDarkMode, screenWidth),
              SizedBox(height: screenHeight * 0.03),
              _buildSectionTitle('Select Shift', isDarkMode),
              const SizedBox(height: 16),
              _buildShiftDropdown(isDarkMode, screenWidth),
              SizedBox(height: screenHeight * 0.05),
              Center(child: _buildCheckAvailabilityButton(isDarkMode, screenWidth)),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isDarkMode) {
    return AppBar(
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
        ),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Get.back(),
      ),
      title: Text(
        'Book DJ',
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, bool isDarkMode) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: isDarkMode ? Colors.white : const Color(0xFF101827),
      ),
    );
  }

  Widget _buildDatePicker(BuildContext context, bool isDarkMode, double screenWidth) {
    return GestureDetector(
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
          builder: (context, child) => Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: Color(0xFFE53935),
                onPrimary: Colors.white,
                surface: Color(0xFF1E1E1E),
                onSurface: Colors.white,
              ),
              dialogBackgroundColor: const Color(0xFF1E1E1E),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFFE53935),
                ),
              ),
            ),
            child: child!,
          ),
        );
        if (pickedDate != null) controller.setSelectedDate(pickedDate);
      },
      child: Obx(
        () => AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: screenWidth,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          decoration: BoxDecoration(
            color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: isDarkMode ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.15),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                Icons.calendar_today_rounded,
                color: isDarkMode ? Colors.grey[400] : const Color(0xFFE53935),
                size: 24,
              ),
              const SizedBox(width: 12),
              // Expanded(
              //   child: Text(
              //     controller.selectedDate.value.isEmpty
              //         ? 'Select Date'
              //         : controller.selectedDate.value,
              //     style: GoogleFonts.poppins(
              //       fontSize: 14,
              //       color: controller.selectedDate.value
              //           ? Colors.grey[400]
              //           : isDarkMode
              //               ? Colors.white
              //               : const Color(0xFF101827),
              //       fontWeight: FontWeight.w500,
              //     ),
              //   ),
              // ),
              Icon(
                Icons.arrow_drop_down_rounded,
                color: isDarkMode ? Colors.grey[400] : const Color(0xFFE53935),
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShiftDropdown(bool isDarkMode, double screenWidth) {
    return Obx(
      () => AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: screenWidth,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isDarkMode ? Colors.black.withOpacity(0.2) : Colors.grey.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: controller.selectedShift.value.isEmpty ? null : controller.selectedShift.value,
            hint: Text(
              'Select Shift',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[400],
                fontWeight: FontWeight.w500,
              ),
            ),
            items: ['Day', 'Night']
                .map(
                  (shift) => DropdownMenuItem(
                    value: shift,
                    child: Text(
                      shift,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: isDarkMode ? Colors.white : const Color(0xFF101827),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value != null) controller.setSelectedShift(value);
            },
            dropdownColor: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
            isExpanded: true,
            icon: Icon(
              Icons.arrow_drop_down_rounded,
              color: isDarkMode ? Colors.grey[400] : const Color(0xFFE53935),
              size: 28,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCheckAvailabilityButton(bool isDarkMode, double screenWidth) {
    return _AnimatedButton(
      isDarkMode: isDarkMode,
      onTap: () {
        // if (controller.selectedDate.value.isNotEmpty &&
        //     controller.selectedShift.value.isNotEmpty) {
        //   Get.to(
        //     () => VehicleAvailabilityScreen(
        //       selectedDate: controller.selectedDate.value,
        //       selectedShift: controller.selectedShift.value,
        //     ),
        //   );
        // } else {
        //   Get.snackbar(
        //     'Incomplete Selection',
        //     'Please select both a date and a shift.',
        //     backgroundColor: const Color(0xFFE53935),
        //     colorText: Colors.white,
        //     snackPosition: SnackPosition.TOP,
        //     margin: const EdgeInsets.all(16),
        //     borderRadius: 12,
        //     duration: const Duration(seconds: 3),
        //     icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
        //     snackStyle: SnackStyle.FLOATING,
        //   );
        // }
      },
      child: Container(
        width: screenWidth * 0.8,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Obx(
            () => controller.isLoading.value
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'Check Availability',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _AnimatedButton extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onTap;
  final Widget child;

  const _AnimatedButton({
    required this.isDarkMode,
    required this.onTap,
    required this.child,
  });

  @override
  _AnimatedButtonState createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            splashColor: Colors.white.withOpacity(0.2),
            highlightColor: Colors.white.withOpacity(0.1),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}