import 'package:customer/customer/controller/customerdashboard_controller.dart';
import 'package:customer/customer/screen/bottomnav_screen.dart';
import 'package:customer/customer/screen/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  final String username = prefs.getString('username') ?? '';
  final String profilePhotoUrl = '';

  runApp(
    MyApp(
      isLoggedIn: isLoggedIn,
      username: username,
      profilePhotoUrl: profilePhotoUrl,
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String username;
  final String profilePhotoUrl;

  const MyApp({
    super.key,
    required this.isLoggedIn,
    required this.username,
    required this.profilePhotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(CustomerDashboardController());

    return GetMaterialApp(
      title: 'Bhadranee Customer App',
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: isLoggedIn
          ? CustomerMainScreen(
              username: username,
              profilePhotoUrl: profilePhotoUrl,
            )
          : RegisterScreen(), // ✅ only show register once
    );
  }
}
