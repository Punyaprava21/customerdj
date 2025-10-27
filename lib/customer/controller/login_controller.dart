import 'package:customer/customer/screen/bottomnav_screen.dart';
import 'package:customer/customer/service/loginservice/login_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isPasswordHidden = true.obs;
  final isLoading = false.obs;

  void togglePasswordVisibility() =>
      isPasswordHidden.value = !isPasswordHidden.value;

  void loginUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please enter email and password");
      return;
    }

    try {
      isLoading.value = true;
      final response = await LoginService.login(email: email, password: password);
      final username = response["customer"]?["name"] ?? "User";
      final token = response["access_token"];

      // ✅ Save login status
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('token', token);
      await prefs.setString('username', username);

      Get.offAll(() => CustomerMainScreen(
            username: username,
            profilePhotoUrl: response["customer"]?["profile_photo_url"] ?? "",
          ));

      Get.snackbar("Welcome", "Hello, $username!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white);
    } catch (e) {
      debugPrint("❌ Login failed: $e");
      Get.snackbar("Error", "Login failed. Check your credentials.");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
