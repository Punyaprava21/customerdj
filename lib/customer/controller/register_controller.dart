import 'package:customer/customer/screen/bottomnav_screen.dart';
import 'package:customer/customer/service/registerservice/registerservice.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RegisterController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final passwordConfirmationController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordHidden = true.obs;
  var isConfirmPasswordHidden = true.obs;

  Future<void> register() async {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        addressController.text.isEmpty ||
        passwordController.text.isEmpty ||
        passwordConfirmationController.text.isEmpty) {
      _showErrorSnackbar("All fields are required");
      return;
    }

    if (passwordController.text != passwordConfirmationController.text) {
      _showErrorSnackbar("Passwords do not match");
      return;
    }

    final data = {
      "name": nameController.text,
      "email": emailController.text,
      "contact_no": phoneController.text,
      "address": addressController.text,
      "password": passwordController.text,
      "password_confirmation": passwordConfirmationController.text,
    };

    try {
      isLoading.value = true;
      final response = await RegisterService.register(data);

      if (response.containsKey("access_token")) {
        final username = response["customer"]?["name"] ?? "User";
        final token = response["access_token"];

        // ✅ Save login state permanently
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('token', token);
        await prefs.setString('username', username);

        _showSuccessSnackbar("Registration successful");

        // Navigate to dashboard
        Get.offAll(() => CustomerMainScreen(
              username: username,
              profilePhotoUrl: response["customer"]?["profile_photo_url"] ?? "",
            ));
      } else {
        final errorMsg = response['message'] ?? 'Registration failed';
        _showErrorSnackbar(errorMsg);
      }
    } catch (e) {
      debugPrint("❌ Exception in register: $e");
      _showErrorSnackbar(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void _showSuccessSnackbar(String message) {
    Get.snackbar("Success", message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white);
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar("Error", message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    addressController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    passwordConfirmationController.dispose();
    super.onClose();
  }
}
