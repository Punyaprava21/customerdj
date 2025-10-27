import 'package:customer/customer/controller/recentactivities_controller.dart';
import 'package:customer/customer/screen/allrecentactivities_section.dart';
import 'package:customer/customer/screen/taprecentdetails.dart';
import 'package:customer/customer/service/recentactivitiesservice/recentactivities_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class RecentActivitiesSection extends StatelessWidget {
  final ThemeData theme;
  final bool isDarkMode;

  const RecentActivitiesSection({
    super.key,
    required this.theme,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RecentActivitiesController());
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: screenWidth * 0.02),
                child: Text(
                  'Recent Activities',
                  style: GoogleFonts.poppins(
                    fontSize: screenWidth * 0.045,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => Get.to(() => const AllRecentActivitiesScreen()),
                child: Container(
                  width: screenWidth * 0.22,
                  height: screenWidth * 0.08,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Colors.redAccent.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    'View All',
                    style: GoogleFonts.poppins(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w600,
                      fontSize: screenWidth * 0.035,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: screenWidth * 0.03),
          controller.isLoading.value
              ? Center(
                  child: CircularProgressIndicator(
                    color: Colors.redAccent,
                    strokeWidth: 3,
                  ),
                )
              : controller.recentActivities.isEmpty
                  ? _buildEmptyState(screenWidth)
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.recentActivities.length > 3
                          ? 3
                          : controller.recentActivities.length,
                      itemBuilder: (context, index) {
                        final activity = controller.recentActivities[index];
                        return GestureDetector(
                          onTap: () {
                            Get.to(
                              () => const ActivityDetailsScreen(),
                              arguments: activity,
                            );
                          },
                          child: _buildActivityCard(context, activity, screenWidth),
                        );
                      },
                    ),
          SizedBox(height: screenWidth * 0.2), // Reduced for better spacing
        ],
      ),
    );
  }

  Widget _buildEmptyState(double screenWidth) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(screenWidth * 0.04),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          'No recent activities found',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: screenWidth * 0.04,
            fontWeight: FontWeight.w500,
            color: isDarkMode ? Colors.white70 : Colors.grey[600],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityCard(
      BuildContext context, Activity activity, double screenWidth) {
    final dateFormat = DateFormat('dd MMM yyyy, HH:mm');
    final createdAt = DateTime.tryParse(activity.createdAt) ?? DateTime.now();

    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: EdgeInsets.only(bottom: screenWidth * 0.03),
        padding: EdgeInsets.all(screenWidth * 0.04),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[850] : Colors.white,
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: isDarkMode
                ? [
                    Colors.grey[900]!.withOpacity(0.9),
                    Colors.grey[850]!.withOpacity(0.8),
                  ]
                : [
                    Colors.white,
                    Colors.grey[100]!.withOpacity(0.9),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: isDarkMode ? Colors.black26 : Colors.grey.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: screenWidth * 0.05,
              backgroundColor: Colors.redAccent.withOpacity(0.15),
              child: Icon(
                Icons.history,
                color: isDarkMode ? Colors.redAccent : Colors.red,
                size: screenWidth * 0.05,
              ),
            ),
            SizedBox(width: screenWidth * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.activityName,
                    style: GoogleFonts.poppins(
                      fontSize: screenWidth * 0.04,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  SizedBox(height: screenWidth * 0.015),
                  Text(
                    dateFormat.format(createdAt),
                    style: GoogleFonts.poppins(
                      fontSize: screenWidth * 0.035,
                      fontWeight: FontWeight.w400,
                      color: isDarkMode ? Colors.white70 : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: screenWidth * 0.04,
              color: isDarkMode ? Colors.white70 : Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }
}