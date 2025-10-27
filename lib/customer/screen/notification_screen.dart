import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:customer/customer/controller/notification_controller.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Color get accent => const Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final controller = Get.put(NotificationController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (controller.notifications.isEmpty) {
        controller.fetchNotifications();
      }
    });

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF5F5F5), // Light mode matches VehicleDetailsScreen
      extendBodyBehindAppBar: true,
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
          'Notifications',
          style: GoogleFonts.poppins(
            color: Colors.white, // White for contrast with AppBar
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: Obx(
          () => RefreshIndicator(
            onRefresh: controller.fetchNotifications,
            color: accent,
            child: controller.notifications.isEmpty
                ? _EmptyNotifications(isDark: isDark, accent: accent)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    itemCount: controller.notifications.length,
                    itemBuilder: (context, index) {
                      final n = controller.notifications[index];
                      final title = (n['title'] ?? 'Notification').toString();
                      final message = (n['message'] ?? '').toString();
                      final type = (n['type'] ?? 'General').toString();
                      final date = (n['date'] ?? '').toString();
                      final isRead = (n['read'] ?? false) == true;

                      final typeColor = type == 'Booking'
                          ? const Color(0xFF0288D1)
                          : type == 'Payment'
                          ? const Color(0xFFF57C00)
                          : type == 'Reminder'
                          ? const Color(0xFF2E7D32)
                          : Colors.grey;

                      return GestureDetector(
                        onTap: () => controller.markAsRead(index),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isDark
                                ? null
                                : const Color(0xFFFFFFFF), // Light mode: white
                            gradient: isDark
                                ? LinearGradient(
                                    colors: [
                                      const Color(0xFF2A2A2A),
                                      const Color(0xFF161616),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  )
                                : null, // No gradient in light mode
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: isDark
                                    ? Colors.black.withOpacity(0.25)
                                    : Colors.grey.withOpacity(
                                        0.2,
                                      ), // Light mode shadow
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                            border: Border.all(
                              color: isDark
                                  ? Colors.white.withOpacity(0.04)
                                  : Colors
                                        .grey[200]!, // Light mode: subtle gray
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: typeColor.withOpacity(0.14),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  type == 'Booking'
                                      ? Icons.event
                                      : type == 'Payment'
                                      ? Icons.monetization_on
                                      : type == 'Reminder'
                                      ? Icons.alarm
                                      : Icons.notifications,
                                  size: 18,
                                  color: typeColor,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            title,
                                            style: GoogleFonts.poppins(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: isDark
                                                  ? Colors.white
                                                  : const Color(
                                                      0xFF333333,
                                                    ), // Light mode: dark gray
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        if (!isRead)
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: accent,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      message.isEmpty ? 'No message' : message,
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: isDark
                                            ? const Color(0xFFB0B0B0)
                                            : const Color(
                                                0xFF666666,
                                              ), // Light mode: lighter gray
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      date,
                                      style: GoogleFonts.poppins(
                                        fontSize: 10,
                                        color: isDark
                                            ? const Color(0xFF8A8A8A)
                                            : const Color(
                                                0xFF666666,
                                              ), // Light mode: lighter gray
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications({required this.isDark, required this.accent});
  final bool isDark;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      children: [
        const SizedBox(height: 40),
        Icon(
          Icons.notifications_off_outlined,
          size: 82,
          color: isDark
              ? const Color(0xFFB0B0B0)
              : accent, // Light mode: red accent
        ),
        const SizedBox(height: 12),
        Text(
          'No Notifications',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDark
                ? Colors.white
                : const Color(0xFF333333), // Light mode: dark gray
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Pull down to refresh',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: isDark
                ? const Color(0xFFB0B0B0)
                : const Color(0xFF666666), // Light mode: lighter gray
          ),
        ),
      ],
    );
  }
}
