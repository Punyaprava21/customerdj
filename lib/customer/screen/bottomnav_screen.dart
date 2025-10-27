import 'package:customer/customer/screen/mybooking_screen.dart';
import 'package:customer/customer/screen/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:customer/customer/screen/customerdashboard_screen.dart';
import 'package:customer/customer/screen/profile_screen.dart';

/// 🔹 Controller for Bottom Nav
class BottomNavController extends GetxController {
  final String username;
  final String profilePhotoUrl;

  BottomNavController({required this.username, required this.profilePhotoUrl});

  var selectedIndex = 0.obs;

  late final List<Widget> screens;

  @override
  void onInit() {
    super.onInit();
    screens = [
      CustomerdashboardScreen(name: username, profilePhotoUrl: profilePhotoUrl),
      const MyBookingsScreen(),
      const PaymentsScreen(),
      const ProfileScreen(),
    ];
  }
}




/// 🔹 Main Bottom Navigation Screen
class CustomerMainScreen extends StatelessWidget {
  final String username;
  final String profilePhotoUrl;

  const CustomerMainScreen({
    super.key,
    required this.username,
    this.profilePhotoUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller = Get.put(
      BottomNavController(username: username, profilePhotoUrl: profilePhotoUrl),
    );

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.selectedIndex.value,
          onTap: (index) => controller.selectedIndex.value = index,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard, size: 20),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.event, size: 20),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.payment, size: 20),
              label: 'Payments',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 20),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
