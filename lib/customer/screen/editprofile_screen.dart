import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:customer/customer/controller/profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
    final formKey = GlobalKey<FormState>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF5F5F5), // Light mode matches VehicleDetailsScreen
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1E1E1E), const Color(0xFF121212)] // Dark mode unchanged
                  : [const Color(0xFFE53935), const Color(0xFFB71C1C)], // Light mode red gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.3), // Light mode shadow
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        title: Text(
          'Edit Profile',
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
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          decoration: BoxDecoration(
            color: isDark
                ? null
                : const Color(0xFFFFFFFF), // Light mode: white
            gradient: isDark
                ? const LinearGradient(
                    colors: [Color(0xFF1C1C1C), Color(0xFF0E0E0E)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                : null, // No gradient in light mode
            borderRadius: BorderRadius.circular(16),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2), // Light mode shadow
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
            border: isDark
                ? null
                : Border.all(color: Colors.grey[200]!), // Light mode: subtle gray
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
            child: Form(
              key: formKey,
              child: ListView(
                children: [
                  _Field(
                    label: 'Full Name',
                    icon: Icons.person_outline,
                    initialValue: controller.username.value,
                    onChanged: (v) => controller.username.value = v,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Please enter your name'
                        : null,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    label: 'Contact No',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    initialValue: controller.phone.value,
                    onChanged: (v) => controller.phone.value = v,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Please enter your contact number';
                      }
                      if (!RegExp(r'^\d{10}$').hasMatch(v)) {
                        return 'Please enter a valid 10-digit phone number';
                      }
                      return null;
                    },
                    isDark: isDark,
                  ),
                  const SizedBox(height: 12),
                  _Field(
                    label: 'Address',
                    icon: Icons.location_on_outlined,
                    initialValue: controller.address.value,
                    onChanged: (v) => controller.address.value = v,
                    maxLines: 2,
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Please enter your address'
                        : null,
                    isDark: isDark,
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () async {
                        debugPrint("➡️ Save Changes button pressed");

                        if (formKey.currentState!.validate()) {
                          debugPrint("➡️ Form validated successfully");
                          try {
                            // Call your controller update function
                            await controller.updateProfile();
                            debugPrint("➡️ Profile updated successfully");

                            // Show success snackbar
                            Get.snackbar(
                              'Success',
                              'Profile updated successfully',
                              backgroundColor: isDark
                                  ? Colors.green
                                  : const Color(0xFF2E7D32), // Light mode: green
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16),
                              duration: const Duration(seconds: 3),
                            );

                            Future.delayed(const Duration(seconds: 3), () {
                              Get.back(); // pop after snackbar duration
                            });
                          } catch (e) {
                            debugPrint("❌ Error updating profile: $e");

                            // Show error snackbar
                            Get.snackbar(
                              'Error',
                              'Failed to update profile: $e',
                              backgroundColor: isDark
                                  ? Colors.redAccent
                                  : const Color(0xFFE53935), // Light mode: red
                              colorText: Colors.white,
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16),
                              duration: const Duration(seconds: 3),
                            );
                          }
                        } else {
                          debugPrint("❌ Form validation failed");

                          // Show validation error snackbar
                          Get.snackbar(
                            'Error',
                            'Please fill all fields correctly',
                            backgroundColor: isDark
                                ? Colors.redAccent
                                : const Color(0xFFE53935), // Light mode: red
                            colorText: Colors.white,
                            snackPosition: SnackPosition.BOTTOM,
                            margin: const EdgeInsets.all(16),
                            duration: const Duration(seconds: 3),
                          );
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF5252), Color(0xFFE53935)], // Red gradient
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Text(
                          'Save Changes',
                          style: GoogleFonts.poppins(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.icon,
    required this.initialValue,
    required this.onChanged,
    required this.isDark,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  final String label;
  final IconData icon;
  final String initialValue;
  final Function(String) onChanged;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onChanged: onChanged,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      style: GoogleFonts.poppins(
        color: isDark ? Colors.white : const Color(0xFF333333), // Light mode: dark gray
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(
          color: isDark ? Colors.grey[400] : const Color(0xFF666666), // Light mode: lighter gray
          fontSize: 13,
        ),
        prefixIcon: Icon(icon, color: Colors.redAccent),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        filled: true,
        fillColor: isDark ? Colors.grey[900] : const Color(0xFFECECEC), // Light mode: light gray
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
        ),
      ),
    );
  }
}