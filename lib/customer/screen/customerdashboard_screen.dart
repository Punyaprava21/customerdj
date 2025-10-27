import 'package:customer/customer/controller/customerdashboard_controller.dart';
import 'package:customer/customer/screen/notification_screen.dart';
import 'package:customer/customer/screen/profile_screen.dart';
import 'package:customer/customer/widget/calendersection.dart';
import 'package:customer/customer/widget/quickactionsection.dart';
import 'package:customer/customer/widget/recentactivitysection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomerdashboardScreen extends StatelessWidget {
  final String name;
  final String profilePhotoUrl;

  const CustomerdashboardScreen({
    super.key,
    required this.name,
    required this.profilePhotoUrl,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final controller = Get.put(CustomerDashboardController());
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[100],
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(context, theme, isDarkMode, screenWidth),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(), // Smooth scrolling
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.04,
            vertical: screenWidth * 0.05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _buildHeaderText(theme, isDarkMode, screenWidth),
              SizedBox(height: screenWidth * 0.04),
              QuickActionsSection(
                theme: theme,
                isDarkMode: isDarkMode,
                controller: controller,
              ),
              SizedBox(height: screenWidth * 0.06),
              CalendarSection(
                theme: theme,
                isDarkMode: isDarkMode,
                controller: controller,
              ),
              SizedBox(height: screenWidth * 0.06),
              RecentActivitiesSection(theme: theme, isDarkMode: isDarkMode),
              SizedBox(height: screenWidth * 0.08), // Extra padding at bottom
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    ThemeData theme,
    bool isDarkMode,
    double screenWidth,
  ) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(
        80,
      ), // Slightly taller for better aesthetics
      child: AppBar(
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
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24), // Softer curve
            ),
            boxShadow: [
              BoxShadow(
                color: isDarkMode
                    ? Colors.black26
                    : Colors.grey.withOpacity(0.3),
                blurRadius: 2,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        leadingWidth: screenWidth * 0.65,
        leading: Padding(
          padding: EdgeInsets.only(left: screenWidth * 0.04, top: 8),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.to(() => const ProfileScreen()),
                child: Hero(
                  tag: 'profile_photo',
                  child: CircleAvatar(
                    radius:
                        screenWidth * 0.07, 
                    backgroundColor: isDarkMode
                        ? Colors.grey[800]
                        : Colors.white,
                    backgroundImage:
                        profilePhotoUrl.isNotEmpty &&
                            Uri.tryParse(profilePhotoUrl)?.hasAuthority == true
                        ? NetworkImage(profilePhotoUrl)
                        : null,
                    child:
                        profilePhotoUrl.isEmpty ||
                            Uri.tryParse(profilePhotoUrl)?.hasAuthority != true
                        ? Icon(
                            Icons.person,
                            color: isDarkMode
                                ? Colors.white70
                                : Colors.grey[700],
                            size: screenWidth * 0.08,
                          )
                        : null,
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.03),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.isEmpty ? 'Guest' : name,
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: screenWidth * 0.045,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_rounded,
              color: Colors.white,
              size: screenWidth * 0.08,
            ),
            onPressed: () => Get.to(() => NotificationScreen()),
            tooltip: 'Notifications',
          ),
        ],
      ),
    );
  }

  // Widget _buildHeaderText(
  //   ThemeData theme,
  //   bool isDarkMode,
  //   double screenWidth,
  // ) {
  //   return Padding(
  //     padding: EdgeInsets.only(left: screenWidth * 0.02),
  //     child: Text(
  //       'Dashboard',
  //       style: GoogleFonts.poppins(
  //         fontSize: screenWidth * 0.06,
  //         fontWeight: FontWeight.w700,
  //         color: isDarkMode ? Colors.white : Colors.black87,
  //       ),
  //     ),
  //   );
  // }
}
