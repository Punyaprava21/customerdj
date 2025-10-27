import 'package:customer/customer/service/customerprofile/customerprofile_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final username = ''.obs;
  final email = ''.obs;
  final phone = ''.obs;
  final address = ''.obs;
  final profilePhotoUrl = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProfileData();
  }

  Future<void> fetchProfileData() async {
    try {
      final profile = await CustomerprofileService.fetchProfile();
      username.value = profile.name;
      email.value = profile.email;
      phone.value = profile.contactNo;
      address.value = profile.address;
      profilePhotoUrl.value = ''; // Update if API provides a photo URL
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile: $e',
          backgroundColor: Colors.redAccent, colorText: Colors.white);
    }
  }

  Future<void> updateProfile() async {
    try {
      final profile = await CustomerprofileService.updateProfile(
        name: username.value,
        email: email.value,
        phoneNumber: phone.value,
        address: address.value,
      );
      // Update observables with the latest data from the server
      username.value = profile.name;
      email.value = profile.email;
      phone.value = profile.contactNo;
      address.value = profile.address;
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }
}