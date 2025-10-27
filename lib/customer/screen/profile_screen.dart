import 'package:customer/customer/screen/editprofile_screen.dart';
import 'package:customer/customer/screen/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:customer/customer/controller/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());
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
                  ? [
                      const Color(0xFF1E1E1E),
                      const Color(0xFF121212),
                    ] // Dark mode unchanged
                  : [
                      const Color(0xFFE53935),
                      const Color(0xFFB71C1C),
                    ], // Light mode red gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? Colors.black26
                    : Colors.grey.withOpacity(0.3), // Light mode shadow
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        // centerTitle: true,
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        //   onPressed: () => Get.back(),
        // ),
      ),
      body: Obx(
        () => RefreshIndicator(
          color: Colors.redAccent,
          backgroundColor: isDark
              ? Colors.black
              : Colors.white, // Light mode: white
          onRefresh: controller.fetchProfileData,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 28, 16, 32),
            child: Column(
              children: [
                // ================= Profile Header Card =================
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.grey[900]
                        : const Color(0xFFFFFFFF), // Light mode: white
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? Colors.black.withOpacity(0.4)
                            : Colors.grey.withOpacity(0.2), // Light mode shadow
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.grey[200]!, // Light mode: subtle gray
                      width: 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      // Profile Image
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.redAccent.withOpacity(0.4),
                            width: 1,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 42,
                          backgroundColor: isDark
                              ? Colors.redAccent.withOpacity(0.15)
                              : Colors.grey[200], // Light mode: subtle gray
                          backgroundImage:
                              controller.profilePhotoUrl.value.isNotEmpty
                              ? NetworkImage(controller.profilePhotoUrl.value)
                              : null,
                          child: controller.profilePhotoUrl.value.isEmpty
                              ? Icon(
                                  Icons.person,
                                  size: 46,
                                  color: isDark
                                      ? Colors.white
                                      : const Color(
                                          0xFF333333,
                                        ), // Light mode: dark gray
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Name
                      Text(
                        controller.username.value.isEmpty
                            ? 'Your Name'
                            : controller.username.value,
                        style: GoogleFonts.poppins(
                          color: isDark
                              ? Colors.white
                              : const Color(
                                  0xFF333333,
                                ), // Light mode: dark gray
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Email + Phone
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: 16,
                            color: isDark
                                ? Colors.white70
                                : const Color(
                                    0xFF666666,
                                  ), // Light mode: lighter gray
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              controller.email.value.isEmpty
                                  ? 'Not available'
                                  : controller.email.value,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.poppins(
                                color: isDark
                                    ? Colors.grey[400]
                                    : const Color(
                                        0xFF666666,
                                      ), // Light mode: lighter gray
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 16,
                            color: isDark
                                ? Colors.white70
                                : const Color(
                                    0xFF666666,
                                  ), // Light mode: lighter gray
                          ),
                          const SizedBox(width: 6),
                          Text(
                            controller.phone.value.isEmpty
                                ? 'Not available'
                                : controller.phone.value,
                            style: GoogleFonts.poppins(
                              color: isDark
                                  ? Colors.grey[400]
                                  : const Color(
                                      0xFF666666,
                                    ), // Light mode: lighter gray
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Edit Button
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () {
                          Get.to(
                            () => const EditProfileScreen(),
                            transition: Transition.rightToLeft,
                            duration: const Duration(milliseconds: 250),
                          );
                        },
                        icon: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF5252),
                                Color(0xFFE53935),
                              ], // Red gradient
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          child: const Icon(
                            Icons.edit,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                        label: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF5252),
                                Color(0xFFE53935),
                              ], // Red gradient
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          child: Text(
                            'Edit Profile',
                            style: GoogleFonts.poppins(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // ================= Details Section =================
                _SectionCard(
                  title: 'Your Details',
                  isDark: isDark,
                  child: Column(
                    children: [
                      _InfoTile(
                        icon: Icons.person_outline,
                        label: 'Full Name',
                        value: controller.username.value,
                        isDark: isDark,
                      ),
                      _TileDivider(isDark: isDark),
                      _InfoTile(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: controller.email.value,
                        isDark: isDark,
                      ),
                      _TileDivider(isDark: isDark),
                      _InfoTile(
                        icon: Icons.phone_outlined,
                        label: 'Contact No',
                        value: controller.phone.value,
                        isDark: isDark,
                      ),
                      _TileDivider(isDark: isDark),
                      _InfoTile(
                        icon: Icons.location_on_outlined,
                        label: 'Address',
                        value: controller.address.value,
                        isDark: isDark,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ================= Logout Button =================
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.redAccent),
                      foregroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => LoginScreen());
                    },
                    icon: const Icon(Icons.logout, size: 20),
                    label: Text(
                      'Logout',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.child,
    required this.isDark,
  });

  final String title;
  final Widget child;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.grey[900]
            : const Color(0xFFFFFFFF), // Light mode: white
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? Colors.white.withOpacity(0.05)
              : Colors.grey[200]!, // Light mode: subtle gray
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.3)
                : Colors.grey.withOpacity(0.2), // Light mode shadow
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: isDark
                        ? Colors.white
                        : const Color(0xFF333333), // Light mode: dark gray
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    this.maxLines = 1,
  });

  final IconData icon;
  final String label;
  final String value;
  final int maxLines;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final displayValue = value.isEmpty ? 'Not available' : value;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 36,
          width: 36,
          decoration: BoxDecoration(
            color: Colors.redAccent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Icon(icon, color: Colors.redAccent, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  color: isDark
                      ? Colors.grey[400]
                      : const Color(0xFF666666), // Light mode: lighter gray
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                displayValue,
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  color: isDark
                      ? Colors.white
                      : const Color(0xFF333333), // Light mode: dark gray
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TileDivider extends StatelessWidget {
  const _TileDivider({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: isDark
          ? Colors.white.withOpacity(0.06)
          : Colors.grey[200]!, // Light mode: subtle gray
      height: 18,
      thickness: 1,
    );
  }
}
