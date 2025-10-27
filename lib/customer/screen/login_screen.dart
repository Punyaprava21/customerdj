import 'package:customer/customer/controller/login_controller.dart';
import 'package:customer/customer/screen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;
    final isSmall = size.height < 700;

    // Dynamic colors
    const primaryColor = Colors.redAccent;
    final backgroundColor = isDark
        ? const Color(0xFF0D0D0D)
        : const Color(0xFFF5F5F5);
    final cardColor = isDark
        ? const Color(0xFF1C1C1C)
        : const Color(0xFFECECEC);
    final textColor = isDark ? Colors.white : const Color(0xFF333333);
    final hintColor = isDark ? Colors.grey[500]! : const Color(0xFF666666);
    final borderColor = isDark
        ? Colors.grey.withOpacity(0.3)
        : Colors.grey[300]!;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Glow Background (for dark mode only)
            if (isDark)
              Positioned(
                top: -size.width * 0.25,
                right: -size.width * 0.25,
                child: Container(
                  width: size.width * 0.5,
                  height: size.width * 0.5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        primaryColor.withOpacity(0.2),
                        Colors.transparent,
                      ],
                      radius: 0.9,
                    ),
                  ),
                ),
              ),
            // Keyboard-aware scroll view
            NotificationListener<OverscrollIndicatorNotification>(
              onNotification: (overscroll) {
                overscroll.disallowIndicator();
                return true;
              },
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.06,
                  vertical: size.height * 0.04,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: size.height * 0.04),
                    // Logo with animation
                    AnimatedScale(
                      scale: isSmall ? 1.0 : 1.1,
                      duration: const Duration(milliseconds: 500),
                      child: Icon(
                        Icons.directions_car_rounded,
                        color: primaryColor,
                        size: size.width * 0.15,
                        semanticLabel: 'App Logo',
                      ),
                    ),
                    SizedBox(height: size.height * 0.04),
                    // Titles
                    Text(
                      "Welcome Back 👋",
                      style: GoogleFonts.poppins(
                        color: textColor,
                        fontSize: size.width * 0.06,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: size.height * 0.01),
                    Text(
                      "Sign in to continue your journey",
                      style: GoogleFonts.poppins(
                        color: hintColor,
                        fontSize: size.width * 0.04,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: size.height * 0.06),
                    // Email Field
                    _buildInputField(
                      controller: controller.emailController,
                      label: "Email",
                      hint: "example@email.com",
                      icon: Icons.email_outlined,
                      cardColor: cardColor,
                      borderColor: borderColor,
                      textColor: textColor,
                      hintColor: hintColor,
                      size: size,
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
                    SizedBox(height: size.height * 0.03),
                    // Password Field
                    Obx(
                      () => _buildInputField(
                        controller: controller.passwordController,
                        label: "Password",
                        hint: "••••••••",
                        icon: Icons.lock_outline,
                        obscureText: controller.isPasswordHidden.value,
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.isPasswordHidden.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: hintColor,
                            semanticLabel: controller.isPasswordHidden.value
                                ? 'Show password'
                                : 'Hide password',
                          ),
                          onPressed: controller.togglePasswordVisibility,
                        ),
                        cardColor: cardColor,
                        borderColor: borderColor,
                        textColor: textColor,
                        hintColor: hintColor,
                        size: size,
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
                    SizedBox(height: size.height * 0.05),
                    // Login Button with Gradient
                    Obx(
                      () => AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: size.height * 0.07,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF5252), Color(0xFFE53935)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: primaryColor.withOpacity(0.4),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () async {
                                  debugPrint("🔹 Login button tapped");
                                  if (controller
                                          .emailController
                                          .text
                                          .isNotEmpty &&
                                      controller
                                          .passwordController
                                          .text
                                          .isNotEmpty) {
                                    controller.loginUser();
                                  } else {
                                    Get.snackbar(
                                      'Error',
                                      'Please fill in all fields',
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: isDark
                                          ? Colors.red
                                          : const Color(0xFFE53935),
                                      colorText: Colors.white,
                                    );
                                  }
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  "LOGIN",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: size.width * 0.045,
                                  ),
                                  semanticsLabel: 'Login Button',
                                ),
                        ),
                      ),
                    ),
                    SizedBox(height: size.height * 0.04),
                    // Register
                    TextButton(
                      onPressed: () => Get.to(() => RegisterScreen()),
                      child: Text(
                        "Don't have an account? Register",
                        style: GoogleFonts.poppins(
                          color: hintColor,
                          fontSize: size.width * 0.04,
                        ),
                        semanticsLabel: 'Navigate to Register Screen',
                      ),
                    ),
                    SizedBox(height: size.height * 0.03),
                    // Footer
                    Text(
                      "© 2025 YourApp. All rights reserved.",
                      style: GoogleFonts.poppins(
                        color: hintColor.withOpacity(0.6),
                        fontSize: size.width * 0.035,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable TextField Builder
  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required Color cardColor,
    required Color borderColor,
    required Color textColor,
    required Color hintColor,
    required Size size,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: hintColor,
            fontSize: size.width * 0.035,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          style: TextStyle(color: textColor, fontSize: size.width * 0.04),
          validator: validator,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: Colors.redAccent,
              size: size.width * 0.05,
            ),
            suffixIcon: suffixIcon,
            hintText: hint,
            hintStyle: TextStyle(color: hintColor, fontSize: size.width * 0.04),
            filled: true,
            fillColor: cardColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: size.width * 0.04,
              vertical: size.width * 0.04,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: borderColor, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: Colors.redAccent, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(14)),
              borderSide: BorderSide(color: Colors.red, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
