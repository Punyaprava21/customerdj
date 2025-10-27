import 'package:customer/customer/controller/register_controller.dart';
import 'package:customer/customer/screen/bottomnav_screen.dart';
import 'package:customer/customer/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final screenHeight = constraints.maxHeight;
        final isLargeScreen = screenWidth > 600;
        final horizontalPadding = isLargeScreen ? screenWidth * 0.15 : 24.0;
        final verticalPadding = isLargeScreen ? 60.0 : 40.0;
        final fontScale = isLargeScreen ? 1.2 : 1.0;
        final cardWidth = isLargeScreen ? screenWidth * 0.6 : screenWidth * 0.9;

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDarkMode
                    ? [const Color(0xFF121212), const Color(0xFF1E1E1E)]
                    : [const Color(0xFFF7F9FC), const Color(0xFFEFF3F6)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: verticalPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // App Logo
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        width: isLargeScreen ? 100 : 70,
                        height: isLargeScreen ? 100 : 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDarkMode
                              ? Colors.redAccent
                              : const Color(0xFFE53935),
                          boxShadow: [
                            BoxShadow(
                              color: isDarkMode
                                  ? Colors.black.withOpacity(0.3)
                                  : Colors.grey.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.app_registration,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // App Title
                      Text(
                        "Create Account",
                        style: GoogleFonts.poppins(
                          color: isDarkMode
                              ? Colors.white
                              : const Color(0xFF101827),
                          fontSize: 22 * fontScale,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Please fill the form to continue",
                        style: GoogleFonts.poppins(
                          color: isDarkMode ? Colors.white70 : Colors.grey[600],
                          fontSize: 12 * fontScale,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Form Card
                      Container(
                        width: cardWidth,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? const Color(0xFF1E1E1E)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: isDarkMode
                                  ? Colors.black.withOpacity(0.2)
                                  : Colors.grey.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Form(
                          key: formKey,
                          child: Column(
                            children: [
                              // Full Name
                              SizedBox(
                                width: double
                                    .infinity, // or a fixed width like 350
                                height:
                                    48, // adjust height as you wish (e.g., 50–60 looks good)
                                child: TextFormField(
                                  controller: controller.nameController,
                                  keyboardType: TextInputType.name,
                                  style: TextStyle(
                                    color: isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF101827),
                                    fontSize: 16 * fontScale,
                                  ),
                                  decoration: _inputDecoration(
                                    label: "Full Name",
                                    icon: Icons.person,
                                    isDark: isDarkMode,
                                    fontScale: fontScale,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your full name';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Email
                              SizedBox(
                                height: 48,
                                width: double.infinity,
                                child: TextFormField(
                                  controller: controller.emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  style: TextStyle(
                                    color: isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF101827),
                                    fontSize: 16 * fontScale,
                                  ),
                                  decoration: _inputDecoration(
                                    label: "Email",
                                    icon: Icons.email,
                                    isDark: isDarkMode,
                                    fontScale: fontScale,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your email';
                                    }
                                    if (!RegExp(
                                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                    ).hasMatch(value)) {
                                      return 'Please enter a valid email';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Address
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: TextFormField(
                                  controller: controller.addressController,
                                  keyboardType: TextInputType.streetAddress,
                                  style: TextStyle(
                                    color: isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF101827),
                                    fontSize: 16 * fontScale,
                                  ),
                                  decoration: _inputDecoration(
                                    label: "Address",
                                    icon: Icons.location_on,
                                    isDark: isDarkMode,
                                    fontScale: fontScale,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your address';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Phone Number
                              SizedBox(
                                height: 48,
                                width: double.infinity,
                                child: TextFormField(
                                  controller: controller.phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: TextStyle(
                                    color: isDarkMode
                                        ? Colors.white
                                        : const Color(0xFF101827),
                                    fontSize: 16 * fontScale,
                                  ),
                                  decoration: _inputDecoration(
                                    label: "Phone Number",
                                    icon: Icons.phone,
                                    isDark: isDarkMode,
                                    fontScale: fontScale,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your phone number';
                                    }
                                    if (!RegExp(
                                      r'^\+?[\d\s-]{10,15}$',
                                    ).hasMatch(value)) {
                                      return 'Please enter a valid phone number';
                                    }
                                    return null;
                                  },
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Password
                              Obx(
                                () => SizedBox(
                                  height: 48,
                                  width: double.infinity,
                                  child: TextFormField(
                                    controller: controller.passwordController,
                                    obscureText:
                                        controller.isPasswordHidden.value,
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF101827),
                                      fontSize: 16 * fontScale,
                                    ),
                                    decoration: _inputDecoration(
                                      label: "Password",
                                      icon: Icons.lock,
                                      isDark: isDarkMode,
                                      fontScale: fontScale,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          controller.isPasswordHidden.value
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: isDarkMode
                                              ? Colors.white70
                                              : Colors.grey[600],
                                          size: 20 * fontScale,
                                        ),
                                        onPressed: () =>
                                            controller.isPasswordHidden.value =
                                                !controller
                                                    .isPasswordHidden
                                                    .value,
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your password';
                                      }
                                      if (value.length < 6) {
                                        return 'Password must be at least 6 characters';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Confirm Password
                              Obx(
                                () => SizedBox(
                                  height: 48,
                                  width: double.infinity,
                                  child: TextFormField(
                                    controller: controller
                                        .passwordConfirmationController,
                                    obscureText: controller
                                        .isConfirmPasswordHidden
                                        .value,
                                    style: TextStyle(
                                      color: isDarkMode
                                          ? Colors.white
                                          : const Color(0xFF101827),
                                      fontSize: 16 * fontScale,
                                    ),
                                    decoration: _inputDecoration(
                                      label: "Confirm Password",
                                      icon: Icons.lock,
                                      isDark: isDarkMode,
                                      fontScale: fontScale,
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          controller
                                                  .isConfirmPasswordHidden
                                                  .value
                                              ? Icons.visibility_off
                                              : Icons.visibility,
                                          color: isDarkMode
                                              ? Colors.white70
                                              : Colors.grey[600],
                                          size: 20 * fontScale,
                                        ),
                                        onPressed: () =>
                                            controller
                                                .isConfirmPasswordHidden
                                                .value = !controller
                                                .isConfirmPasswordHidden
                                                .value,
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please confirm your password';
                                      }
                                      if (value !=
                                          controller.passwordController.text) {
                                        return 'Passwords do not match';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30),

                              // Register Button
                              Obx(
                                () => AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  width: double.infinity,
                                  height: 55,
                                  child: ElevatedButton(
                                    onPressed: controller.isLoading.value
                                        ? null
                                        : () async {
                                            if (formKey.currentState!
                                                .validate()) {
                                              try {
                                                await controller.register();
                                                Get.off(
                                                  () => Get.off(
                                                    () => CustomerMainScreen(
                                                      username: controller
                                                          .nameController
                                                          .text
                                                          .trim(),
                                                      profilePhotoUrl: "",
                                                    ),
                                                  ),
                                                );
                                              } catch (e) {
                                                Get.snackbar(
                                                  'Error',
                                                  e.toString(),
                                                  snackPosition:
                                                      SnackPosition.BOTTOM,
                                                  backgroundColor: isDarkMode
                                                      ? Colors.grey[800]
                                                      : Colors.white,
                                                  colorText: isDarkMode
                                                      ? Colors.white
                                                      : const Color(0xFF101827),
                                                  margin: const EdgeInsets.all(
                                                    16,
                                                  ),
                                                  borderRadius: 12,
                                                );
                                              }
                                            }
                                          },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      padding: EdgeInsets.zero,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      elevation: 5,
                                    ),
                                    child: Ink(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: isDarkMode
                                              ? [
                                                  Colors.redAccent,
                                                  const Color(0xFFE53935),
                                                ]
                                              : [
                                                  const Color(0xFFE53935),
                                                  Colors.redAccent,
                                                ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        height: 45,
                                        alignment: Alignment.center,
                                        child: controller.isLoading.value
                                            ? const CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 3,
                                              )
                                            : Text(
                                                "Register",
                                                style: GoogleFonts.poppins(
                                                  color: Colors.white,
                                                  fontSize: 16 * fontScale,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Login Redirect
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account?",
                            style: GoogleFonts.poppins(
                              color: isDarkMode
                                  ? Colors.white70
                                  : Colors.grey[600],
                              fontSize: 13 * fontScale,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Get.to(() => const LoginScreen());
                            },
                            child: Text(
                              "Login",
                              style: GoogleFonts.poppins(
                                color: isDarkMode
                                    ? Colors.redAccent
                                    : const Color(0xFFE53935),
                                fontSize: 14 * fontScale,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    required bool isDark,
    required double fontScale,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: isDark ? Colors.white70 : Colors.grey[600],
        fontSize: 13 * fontScale,
      ),
      prefixIcon: Icon(
        icon,
        color: isDark ? Colors.redAccent : const Color(0xFFE53935),
        size: 18 * fontScale,
      ),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isDark ? Colors.grey[800]! : Colors.grey[300]!,
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isDark ? Colors.redAccent : const Color(0xFFE53935),
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}
