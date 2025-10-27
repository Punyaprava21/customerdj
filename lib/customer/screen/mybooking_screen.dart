// import 'package:customer/customer/controller/mybooking_controller.dart';
// import 'package:customer/customer/models/mybooking_model.dart';
// import 'package:customer/customer/screen/custominvoice_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';

// class MyBookingsScreen extends StatelessWidget {
//   const MyBookingsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDarkMode = theme.brightness == Brightness.dark;
//     final controller = Get.put(MyBookingsController());
//     final TextEditingController _searchController = TextEditingController();

//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final screenWidth = constraints.maxWidth;
//         final isLargeScreen = screenWidth > 600;
//         final horizontalPadding = isLargeScreen ? screenWidth * 0.05 : 12.0;
//         final verticalPadding = isLargeScreen ? 24.0 : 12.0;
//         final fontScale = isLargeScreen ? 1.2 : 1.0;

//         return Scaffold(
//           backgroundColor: isDarkMode
//               ? const Color(0xFF0D0D0D)
//               : const Color(0xFFF7F9FC),
//           appBar: AppBar(
//             toolbarHeight: isLargeScreen ? 60 : 55,
//             title: Text(
//               'My Bookings',
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18 * fontScale,
//                 color: isDarkMode ? Colors.white : const Color(0xFF101827),
//               ),
//             ),
//             centerTitle: isLargeScreen,
//             backgroundColor: Colors.transparent,
//             elevation: 0,
//             flexibleSpace: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: isDarkMode
//                       ? [Colors.grey.shade900, Colors.black87]
//                       : [Colors.white, Colors.grey.shade200],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//                 borderRadius: const BorderRadius.vertical(
//                   bottom: Radius.circular(24),
//                 ),
//               ),
//             ),
//           ),
//           body: SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//               horizontal: horizontalPadding,
//               vertical: verticalPadding,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Search Field
//                 TextField(
//                   controller: _searchController,
//                   onChanged: (val) => controller.setSearchQuery(val),
//                   decoration: InputDecoration(
//                     hintText: 'Search by Place, Vehicle, or Description',
//                     prefixIcon: Icon(
//                       Icons.search,
//                       color: Colors.grey,
//                       size: 20 * fontScale,
//                     ),
//                     filled: true,
//                     fillColor: isDarkMode ? Colors.grey[850] : Colors.white,
//                     contentPadding: const EdgeInsets.symmetric(
//                       vertical: 8,
//                       horizontal: 8,
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(16),
//                       borderSide: BorderSide.none,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Filters Row: Day / Night / Date
//                 Obx(
//                   () => Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _filterButton(
//                         'All',
//                         controller.selectedShift.value == 'All',
//                         () => controller.setShiftFilter('All'),
//                         isDarkMode,
//                       ),
//                       _filterButton(
//                         'Day',
//                         controller.selectedShift.value == 'day',
//                         () => controller.setShiftFilter('day'),
//                         isDarkMode,
//                       ),
//                       _filterButton(
//                         'Night',
//                         controller.selectedShift.value == 'night',
//                         () => controller.setShiftFilter('night'),
//                         isDarkMode,
//                       ),
//                       GestureDetector(
//                         onTap: () async {
//                           DateTime? picked = await showDatePicker(
//                             context: context,
//                             initialDate: DateTime.now(),
//                             firstDate: DateTime(2022),
//                             lastDate: DateTime(2100),
//                           );
//                           if (picked != null) {
//                             controller.setDateFilter(
//                               DateFormat('yyyy-MM-dd').format(picked),
//                             );
//                           }
//                         },
//                         child: CircleAvatar(
//                           radius: 20,
//                           backgroundColor: isDarkMode
//                               ? Colors.grey[700]
//                               : Colors.grey[300],
//                           child: Icon(
//                             Icons.date_range,
//                             color: isDarkMode ? Colors.white : Colors.black87,
//                             size: 20,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Stats Row
//                 Obx(
//                   () => Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _statCard(
//                         'Total Bookings',
//                         '${controller.filteredBookings.length}',
//                         isDarkMode,
//                         screenWidth * 0.45,
//                       ),
//                       _statCard(
//                         'Pending Amount',
//                         '₹${controller.getTotalPendingAmount().toStringAsFixed(2)}',
//                         isDarkMode,
//                         screenWidth * 0.45,
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 16),

//                 // Booking List
//                 Obx(() {
//                   if (controller.isLoading.value) {
//                     return SizedBox(
//                       height: 200,
//                       child: const Center(child: CircularProgressIndicator()),
//                     );
//                   }
//                   if (controller.filteredBookings.isEmpty) {
//                     return SizedBox(
//                       height: 200,
//                       child: Center(
//                         child: Text(
//                           'No bookings found',
//                           style: GoogleFonts.poppins(),
//                         ),
//                       ),
//                     );
//                   }
//                   return Column(
//                     children: controller.filteredBookings
//                         .map(
//                           (booking) => BookingCard(
//                             booking: booking,
//                             isDark: isDarkMode,
//                             fontScale: fontScale,
//                             cardWidth: screenWidth - 24,
//                           ),
//                         )
//                         .toList(),
//                   );
//                 }),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _filterButton(
//     String label,
//     bool selected,
//     VoidCallback onTap,
//     bool isDark,
//   ) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(30),
//           color: selected
//               ? const Color(0xFFE53935)
//               : (isDark ? Colors.grey[800] : Colors.grey[200]),
//           border: Border.all(
//             color: selected ? Colors.white : Colors.red,
//             width: 1.5,
//           ),
//         ),
//         child: Text(
//           label,
//           style: GoogleFonts.poppins(
//             color: selected ? Colors.white : Colors.black87,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _statCard(String title, String value, bool isDark, double width) {
//     return Container(
//       width: width,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: isDark ? Colors.grey[850] : Colors.white,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 12,
//               color: isDark ? Colors.grey[400] : Colors.grey[700],
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             value,
//             style: GoogleFonts.poppins(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               color: isDark ? Colors.white : Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // BookingCard implementation remains the same as your previous version

// class BookingCard extends StatelessWidget {
//   final Booking booking; // Updated to use Booking model
//   final bool isDark;
//   final double fontScale;
//   final double cardWidth;

//   const BookingCard({
//     super.key,
//     required this.booking,
//     required this.isDark,
//     required this.fontScale,
//     required this.cardWidth,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<MyBookingsController>();
//     final index = controller.filteredBookings.indexOf(booking);

//     return GestureDetector(
//       onTap: () {
//         Get.to(() => BookingDetailsScreen(), arguments: booking);
//       },
//       child: Container(
//         width: cardWidth,
//         margin: const EdgeInsets.symmetric(vertical: 6),
//         decoration: BoxDecoration(
//           color: isDark ? Colors.grey[850] : Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: isDark
//                   ? Colors.black.withOpacity(0.2)
//                   : Colors.grey.withOpacity(0.2),
//               blurRadius: 6,
//               offset: const Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Top date/shift bar
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               decoration: const BoxDecoration(
//                 color: Color(0xFFE53935),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(16),
//                   topRight: Radius.circular(16),
//                 ),
//               ),
//               child: Text(
//                 '${booking.date} / ${booking.shift}',
//                 style: GoogleFonts.poppins(
//                   fontSize: 10 * fontScale,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.white,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ),

//             // Booking Info
//             Padding(
//               padding: const EdgeInsets.all(8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     booking.vehicle.name,
//                     style: GoogleFonts.poppins(
//                       fontSize: 14 * fontScale,
//                       fontWeight: FontWeight.w600,
//                       color: isDark ? Colors.white : const Color(0xFF101827),
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 4),
//                   _buildInfoRow(
//                     Icons.directions_car,
//                     'From: ${booking.startingPlace}',
//                     fontScale,
//                     isDark,
//                   ),
//                   _buildInfoRow(
//                     Icons.location_on,
//                     'To: ${booking.endingPlace}',
//                     fontScale,
//                     isDark,
//                   ),
//                   _buildInfoRow(
//                     Icons.access_time,
//                     'Time: ${booking.startTime} - ${booking.endTime}',
//                     fontScale,
//                     isDark,
//                   ),
//                   _buildInfoRow(
//                     Icons.info,
//                     'Status: ${booking.status}',
//                     fontScale,
//                     isDark,
//                   ),
//                   const SizedBox(height: 8),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _buildAmountColumn(
//                         'Total',
//                         '₹${booking.fullAmount.toStringAsFixed(2)}',
//                         fontScale,
//                         isDark,
//                       ),
//                       _buildAmountColumn(
//                         'Advance',
//                         '₹${booking.advanceAmount.toStringAsFixed(2)}',
//                         fontScale,
//                         isDark,
//                       ),
//                       _buildAmountColumn(
//                         'Due',
//                         '₹${booking.pendingAmount.toStringAsFixed(2)}',
//                         fontScale,
//                         isDark,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             // Action Button (Pay/Invoice)
//        Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             child: Align(
//               alignment: Alignment.centerRight,
//               child: _buildButton(
//                 text: booking.status == 'pending' ? 'Pay Now' : 'Invoice',

//                 onTap: booking.status == 'pending'
//                     ? () => controller.payNow(index)
//                     : booking.invoice != null
//                         ? () => Get.to(() => const InvoiceScreen(), arguments: booking)
//                         : () => Get.snackbar(
//                               'Error',
//                               'No invoice available for this booking',
//                               backgroundColor: isDark ? Colors.grey[800] : Colors.white,
//                               colorText: isDark ? Colors.white : const Color(0xFF101827),
//                               snackPosition: SnackPosition.BOTTOM,
//                             ),
//                 enabled: booking.status == 'pending' || booking.invoice != null,
//                 fontScale: fontScale,
//                 isDark: isDark,
//               )))
//           ],

//         ),
//       ),
//     );
//   }

//   Widget _buildInfoRow(
//     IconData icon,
//     String text,
//     double fontScale,
//     bool isDark,
//   ) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 2),
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             size: 12 * fontScale,
//             color: isDark ? const Color(0xFFB0B0B0) : const Color(0xFF6B7280),
//           ),
//           const SizedBox(width: 4),
//           Expanded(
//             child: Text(
//               text,
//               style: GoogleFonts.poppins(
//                 fontSize: 11 * fontScale,
//                 fontWeight: FontWeight.w500,
//                 color: isDark ? Colors.white : const Color(0xFF101827),
//               ),
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAmountColumn(
//     String title,
//     String value,
//     double fontScale,
//     bool isDark,
//   ) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: GoogleFonts.poppins(
//             fontSize: 10 * fontScale,
//             fontWeight: FontWeight.w500,
//             color: isDark ? const Color(0xFFB0B0B0) : const Color(0xFF6B7280),
//           ),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           value,
//           style: GoogleFonts.poppins(
//             fontSize: 11 * fontScale,
//             fontWeight: FontWeight.w600,
//             color: isDark ? Colors.white : const Color(0xFF101827),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildButton({
//     required String text,
//     required VoidCallback? onTap,
//     required bool enabled,
//     required double fontScale,
//     required bool isDark,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//         decoration: BoxDecoration(
//           color: enabled
//               ? const Color(0xFFE53935)
//               : Colors.grey.withOpacity(0.5),
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: enabled
//               ? [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.2),
//                     blurRadius: 4,
//                     offset: const Offset(0, 2),
//                   ),
//                 ]
//               : null,
//         ),
//         child: Text(
//           text,
//           style: GoogleFonts.poppins(
//             fontSize: 12 * fontScale,
//             fontWeight: FontWeight.w600,
//             color: enabled ? Colors.white : Colors.grey[400],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class BookingDetailsScreen extends StatelessWidget {
//   const BookingDetailsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final isDarkMode = theme.brightness == Brightness.dark;

//     // Get booking data from previous screen
//     final Booking booking =
//         Get.arguments ??
//         Booking(
//           id: 0,
//           vehicleId: '',
//           date: '',
//           shift: '',
//           startingPlace: '',
//           endingPlace: '',
//           startTime: '',
//           endTime: '',
//           fullAmount: 0.0,
//           advanceAmount: 0.0,
//           pendingAmount: 0.0,
//           description: '',
//           status: '',
//           paymentStatus: '',
//           vehicle: Vehicle(
//             id: 0,
//             name: '',
//             type: '',
//             priceDay: 0.0,
//             priceNight: 0.0,
//             details: '',
//             status: '',
//           ),
//           invoice: Invoice(
//             id: 0,
//             invoiceNo: '',
//             bookingId: '',
//             issueDate: '',
//             status: '',
//           ),
//           transactions: [],
//         );

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[100],
//       appBar: AppBar(
//         backgroundColor: isDarkMode
//             ? const Color(0xFF1E1E1E)
//             : const Color(0xFFE53935),
//         title: Text(
//           'Booking Details',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 18),
//         ),
//       ),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           final screenWidth = constraints.maxWidth;
//           final isLargeScreen = screenWidth > 600;
//           final horizontalPadding = isLargeScreen ? screenWidth * 0.05 : 16.0;
//           final fontScale = isLargeScreen ? 1.2 : 1.0;

//           return SingleChildScrollView(
//             padding: EdgeInsets.symmetric(
//               horizontal: horizontalPadding,
//               vertical: 16,
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Date & Shift
//                 _buildDetailCard(
//                   title: 'Date & Shift',
//                   content: '${booking.date} / ${booking.shift}',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 const SizedBox(height: 12),

//                 // Vehicle Info
//                 _buildDetailCard(
//                   title: 'Vehicle',
//                   content: '${booking.vehicle.name} (${booking.vehicle.type})',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 const SizedBox(height: 12),

//                 // Route Info
//                 _buildDetailCard(
//                   title: 'Route',
//                   content:
//                       'From: ${booking.startingPlace}\nTo: ${booking.endingPlace}\nTime: ${booking.startTime} - ${booking.endTime}',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 const SizedBox(height: 12),

//                 // Booking Status
//                 _buildDetailCard(
//                   title: 'Status',
//                   content: booking.status,
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 const SizedBox(height: 12),

//                 // Payment Info
//                 _buildAmountRow(
//                   title: 'Total Amount',
//                   value: '₹${booking.fullAmount.toStringAsFixed(2)}',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 _buildAmountRow(
//                   title: 'Advance Paid',
//                   value: '₹${booking.advanceAmount.toStringAsFixed(2)}',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 _buildAmountRow(
//                   title: 'Pending Amount',
//                   value: '₹${booking.pendingAmount.toStringAsFixed(2)}',
//                   isDark: isDarkMode,
//                   fontScale: fontScale,
//                 ),
//                 const SizedBox(height: 16),

//                 // Invoice Info
//                 if (booking.invoice != null)
//                   _buildDetailCard(
//                     title: 'Invoice',
//                     content:
//                         'Invoice No: ${booking.invoice.invoiceNo}\nIssue Date: ${booking.invoice.issueDate}',
//                     isDark: isDarkMode,
//                     fontScale: fontScale,
//                   ),
//                 const SizedBox(height: 12),

//                 // Description
//                 if (booking.description.isNotEmpty)
//                   _buildDetailCard(
//                     title: 'Description',
//                     content: booking.description,
//                     isDark: isDarkMode,
//                     fontScale: fontScale,
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildDetailCard({
//     required String title,
//     required String content,
//     required bool isDark,
//     required double fontScale,
//   }) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: isDark ? Colors.grey[850] : Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: isDark
//                 ? Colors.black.withOpacity(0.2)
//                 : Colors.grey.withOpacity(0.2),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 14 * fontScale,
//               fontWeight: FontWeight.w500,
//               color: isDark ? Colors.grey[400] : Colors.grey[700],
//             ),
//           ),
//           const SizedBox(height: 6),
//           Text(
//             content,
//             style: GoogleFonts.poppins(
//               fontSize: 16 * fontScale,
//               fontWeight: FontWeight.w600,
//               color: isDark ? Colors.white : Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildAmountRow({
//     required String title,
//     required String value,
//     required bool isDark,
//     required double fontScale,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 8),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: isDark ? Colors.grey[850] : Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: isDark
//                 ? Colors.black.withOpacity(0.2)
//                 : Colors.grey.withOpacity(0.2),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//               fontSize: 14 * fontScale,
//               fontWeight: FontWeight.w500,
//               color: isDark ? Colors.grey[400] : Colors.grey[700],
//             ),
//           ),
//           Text(
//             value,
//             style: GoogleFonts.poppins(
//               fontSize: 16 * fontScale,
//               fontWeight: FontWeight.w600,
//               color: isDark ? Colors.white : Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:customer/customer/controller/mybooking_controller.dart';
import 'package:customer/customer/models/mybooking_model.dart';
import 'package:customer/customer/screen/notification_screen.dart';
import 'package:customer/customer/screen/profile_screen.dart';
import 'package:customer/customer/service/mybookingservice/mybookingservice.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class MyBookingsScreen extends StatelessWidget {
  const MyBookingsScreen({super.key});

  Color get primaryAccent => const Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final controller = Get.put(MyBookingsController());
    final searchCtrl = TextEditingController();

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF5F5F5),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1E1E1E), const Color(0xFF121212)]
                  : [const Color(0xFFE53935), const Color(0xFFB71C1C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(20),
            ),
            boxShadow: [
              BoxShadow(
                color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.68,
        leading: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.to(() => const ProfileScreen()),
                child: CircleAvatar(
                  radius: 22,
                  backgroundColor: isDark
                      ? Colors.white.withOpacity(0.12)
                      : Colors.grey[200],
                  child: Icon(
                    Icons.person,
                    color: isDark ? Colors.white : const Color(0xFF333333),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'My Bookings',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 17,
                  ),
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
              size: 26,
            ),
            onPressed: () => Get.to(() => NotificationScreen()),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // Search
            TextField(
              controller: searchCtrl,
              onChanged: controller.setSearchQuery,
              style: GoogleFonts.poppins(
                color: isDark ? Colors.white : const Color(0xFF333333),
              ),
              decoration: InputDecoration(
                hintText: 'Search by place, vehicle, description',
                hintStyle: GoogleFonts.poppins(
                  color: isDark ? Colors.white54 : const Color(0xFF666666),
                  fontSize: 13,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: isDark ? Colors.white60 : const Color(0xFF666666),
                  size: 20,
                ),
                filled: true,
                fillColor: isDark
                    ? const Color(0xFF1A1A1A)
                    : const Color(0xFFECECEC),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Filters
            Obx(
              () => Row(
                children: [
                  _FilterChip(
                    label: 'All',
                    active: controller.selectedShift.value == 'All',
                    onTap: () => controller.setShiftFilter('All'),
                    isDark: isDark,
                    accent: primaryAccent,
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Day',
                    active: controller.selectedShift.value == 'day',
                    onTap: () => controller.setShiftFilter('day'),
                    isDark: isDark,
                    accent: primaryAccent,
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'Night',
                    active: controller.selectedShift.value == 'night',
                    onTap: () => controller.setShiftFilter('night'),
                    isDark: isDark,
                    accent: primaryAccent,
                  ),
                  const Spacer(),
                  _DateButton(isDark: isDark, onPick: controller.setDateFilter),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // Stats Row
            Obx(
              () => Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      title: 'Total Bookings',
                      value: '${controller.filteredBookings.length}',
                      isDark: isDark,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _StatCard(
                      title: 'Pending Amount',
                      value:
                          '₹${controller.getTotalPendingAmount().toStringAsFixed(2)}',
                      isDark: isDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // List
            Obx(() {
              if (controller.isLoading.value) {
                return SizedBox(
                  height: 220,
                  child: Center(
                    child: CircularProgressIndicator(color: primaryAccent),
                  ),
                );
              }
              if (controller.filteredBookings.isEmpty) {
                return _EmptyBookings(isDark: isDark, accent: primaryAccent);
              }

              return Column(
                children: controller.filteredBookings.map((booking) {
                  final index = controller.filteredBookings.indexOf(booking);
                  return _BookingCard(
                    booking: booking,
                    isDark: isDark,
                    onPayNow: () {}, // Unused but kept for compatibility
                  );
                }).toList(),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
    required this.isDark,
    required this.accent,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;
  final bool isDark;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: active
              ? accent
              : (isDark ? const Color(0xFF1F1F1F) : const Color(0xFFFFFFFF)),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.08) : Colors.grey[200]!,
          ),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: accent.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : [],
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: active
                ? Colors.white
                : (isDark ? Colors.white70 : const Color(0xFF333333)),
          ),
        ),
      ),
    );
  }
}

class _DateButton extends StatelessWidget {
  const _DateButton({required this.isDark, required this.onPick});
  final bool isDark;
  final void Function(String formatted) onPick;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final now = DateTime.now();
        final picked = await showDatePicker(
          context: context,
          initialDate: now,
          firstDate: DateTime(2022),
          lastDate: DateTime(now.year + 2),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.dark(
                  primary: const Color(0xFFE53935),
                  surface: isDark
                      ? const Color(0xFF1A1A1A)
                      : const Color(0xFFECECEC),
                  onSurface: isDark ? Colors.white : const Color(0xFF333333),
                ),
              ),
              child: child!,
            );
          },
        );
        if (picked != null) {
          final formatted =
              '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
          onPick(formatted);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F1F1F) : const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey[200]!,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.date_range,
              size: 18,
              color: isDark ? Colors.white70 : const Color(0xFF666666),
            ),
            const SizedBox(width: 8),
            Text(
              'Date',
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                color: isDark ? Colors.white70 : const Color(0xFF333333),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.isDark,
  });

  final String title;
  final String value;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.24)
                : Colors.grey.withOpacity(0.18),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.04) : Colors.grey[200]!,
        ),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isDark ? Colors.white70 : const Color(0xFF666666),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: isDark ? Colors.white : const Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({
    required this.booking,
    required this.isDark,
    required this.onPayNow, // Kept for compatibility, but unused
  });

  final Booking booking;
  final bool isDark;
  final VoidCallback
  onPayNow; // Unused but kept to avoid breaking the interface

  @override
  Widget build(BuildContext context) {
    final isPending =
        booking.pendingAmount > 0; // Check for pending amount to highlight

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A1A1A) : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.24)
                : Colors.grey.withOpacity(0.18),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.04) : Colors.grey[200]!,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top red bar with date/shift
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isPending
                  ? const Color(0xFFB00020)
                  : const Color(0xFFE53935),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Text(
              '${booking.date} • ${booking.shift}',
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.vehicle.name,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF333333),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                _kv(
                  icon: Icons.directions_car,
                  text: 'From: ${booking.startingPlace}',
                  isDark: isDark,
                ),
                _kv(
                  icon: Icons.location_on,
                  text: 'To: ${booking.endingPlace}',
                  isDark: isDark,
                ),
                _kv(
                  icon: Icons.access_time,
                  text: 'Time: ${booking.startTime} - ${booking.endTime}',
                  isDark: isDark,
                ),
                _kv(
                  icon: Icons.info_outline,
                  text: 'Status: ${booking.status}',
                  isDark: isDark,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _amount('Total', booking.fullAmount, isDark),
                    ),
                    Expanded(
                      child: _amount('Advance', booking.advanceAmount, isDark),
                    ),
                    Expanded(
                      child: _amount(
                        'Due',
                        booking.pendingAmount,
                        isDark,
                        highlight: isPending,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: Tooltip(
                    message: 'Download invoice',
                    child: GestureDetector(
                      onTap: () async {
                        final scaffoldMessenger = ScaffoldMessenger.of(context);
                        try {
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Downloading invoice...',
                                style: TextStyle(color: Colors.white),
                              ),
                              duration: const Duration(seconds: 3),
                              backgroundColor: isDark
                                  ? const Color(0xFF1F1F1F)
                                  : const Color(0xFF333333),
                            ),
                          );
                          await BookingService.downloadInvoice(
                            booking.id.toString(),
                          );
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: const Text(
                                'Invoice downloaded successfully!',
                              ),
                              duration: const Duration(seconds: 3),
                              backgroundColor: isDark
                                  ? const Color(0xFF1F1F1F)
                                  : const Color(0xFF333333),
                            ),
                          );
                        } catch (e) {
                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text('Failed to download invoice: $e'),
                              duration: const Duration(seconds: 3),
                              backgroundColor: isDark
                                  ? const Color(0xFF1F1F1F)
                                  : const Color(0xFFE53935),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF374151),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.description,
                              size: 16,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Invoice',
                              style: GoogleFonts.poppins(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kv({
    required IconData icon,
    required String text,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        children: [
          Icon(
            icon,
            size: 14,
            color: isDark ? const Color(0xFFB0B0B0) : const Color(0xFF666666),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                color: isDark ? Colors.white : const Color(0xFF333333),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _amount(
    String title,
    double value,
    bool isDark, {
    bool highlight = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: isDark ? const Color(0xFF9CA3AF) : const Color(0xFF666666),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '₹${value.toStringAsFixed(2)}',
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: highlight
                ? const Color(0xFFB00020) // Highlight pending amount in red
                : (isDark ? Colors.white : const Color(0xFF333333)),
          ),
        ),
      ],
    );
  }
}

class _EmptyBookings extends StatelessWidget {
  const _EmptyBookings({required this.isDark, required this.accent});
  final bool isDark;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy,
            size: 82,
            color: isDark ? const Color(0xFFB0B0B0) : accent,
          ),
          const SizedBox(height: 12),
          Text(
            'No bookings found',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Try adjusting filters',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: isDark ? const Color(0xFFB0B0B0) : const Color(0xFF666666),
            ),
          ),
        ],
      ),
    );
  }
}
