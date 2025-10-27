import 'dart:io';
import 'package:customer/customer/models/mybooking_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:permission_handler/permission_handler.dart';

class InvoiceScreen extends StatelessWidget {
  const InvoiceScreen({super.key});

  Color get primaryAccent => const Color(0xFFE53935);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;

    // Get booking from arguments
    final bookingArg = Get.arguments;
    if (bookingArg == null || bookingArg is! Booking) {
      return _buildErrorScreen(context, "No invoice available");
    }

    final booking = bookingArg as Booking;

    // Check if invoice is available
    if (booking.invoice == null) {
      return _buildErrorScreen(
        context,
        "Invoice not available for this booking.",
      );
    }

    final invoice = booking.invoice!;
    final vehicle = booking.vehicle;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF7F9FC),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E1E1E), Color(0xFF121212)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
          ),
        ),
        title: Text(
          'Invoice',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.download_rounded,
              color: Colors.white,
              size: 26,
            ),
            onPressed: () => _downloadInvoice(context, booking, invoice),
            tooltip: 'Download Invoice',
          ),
          IconButton(
            icon: const Icon(
              Icons.share_rounded,
              color: Colors.white,
              size: 26,
            ),
            onPressed: () => _shareInvoice(context, booking, invoice),
            tooltip: 'Share Invoice',
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Invoice Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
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
                    color: Colors.white.withOpacity(isDark ? 0.04 : 0.06),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Center(
                      child: Text(
                        'Invoice',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF101827),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Invoice Info
                    _buildDetailRow(context, 'Invoice No:', invoice.invoiceNo),
                    _buildDetailRow(
                      context,
                      'Booking ID:',
                      booking.id.toString(),
                    ),
                    _buildDetailRow(
                      context,
                      'Customer ID:',
                      booking.customerId ?? '-',
                    ),
                    _buildDetailRow(
                      context,
                      'Vehicle:',
                      '${vehicle.name} (${vehicle.type})',
                    ),
                    _buildDetailRow(context, 'Date:', booking.date),
                    _buildDetailRow(context, 'Shift:', booking.shift),
                    _buildDetailRow(context, 'Start Time:', booking.startTime),
                    _buildDetailRow(context, 'End Time:', booking.endTime),
                    _buildDetailRow(
                      context,
                      'Total Amount:',
                      '₹${booking.fullAmount.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow(
                      context,
                      'Advance Paid:',
                      '₹${booking.advanceAmount.toStringAsFixed(2)}',
                    ),
                    _buildDetailRow(
                      context,
                      'Pending Amount:',
                      '₹${booking.pendingAmount.toStringAsFixed(2)}',
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Description',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? Colors.white70
                            : const Color(0xFF6B7280),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.description.isEmpty ? '-' : booking.description,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: isDark ? Colors.white : const Color(0xFF101827),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Footer
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F1F1F) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withOpacity(isDark ? 0.04 : 0.06),
                  ),
                ),
                child: Text(
                  'Thank you for your booking!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : const Color(0xFF101827),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build error screen
  Widget _buildErrorScreen(BuildContext context, String message) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E0E0E)
          : const Color(0xFFF7F9FC),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E1E1E), Color(0xFF121212)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(18)),
          ),
        ),
        title: Text(
          'Invoice',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 17,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Text(
            message,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: primaryAccent,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  /// Helper for label-value rows
  Widget _buildDetailRow(BuildContext context, String label, String value) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white70 : const Color(0xFF6B7280),
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF101827),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Generate and download the invoice as a PDF
  Future<void> _downloadInvoice(
    BuildContext context,
    Booking booking,
    Invoice invoice,
  ) async {
    try {
      debugPrint('Starting invoice download for invoice: ${invoice.invoiceNo}');

      // Request storage permission (if needed)
      if (Platform.isAndroid) {
        final storageStatus = await Permission.storage.request();
        final manageStorageStatus = await Permission.manageExternalStorage
            .request();
        if (storageStatus != PermissionStatus.granted &&
            manageStorageStatus != PermissionStatus.granted) {
          debugPrint('Storage permission denied');
          Get.snackbar(
            'Error',
            'Storage permission denied. Cannot save invoice.',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
          return;
        }
      }

      // Create PDF
      final pdf = pw.Document();
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  'Invoice',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              _buildPdfDetailRow('Invoice No:', invoice.invoiceNo),
              _buildPdfDetailRow('Booking ID:', booking.id.toString()),
              _buildPdfDetailRow('Customer ID:', booking.customerId ?? '-'),
              _buildPdfDetailRow(
                'Vehicle:',
                '${booking.vehicle.name} (${booking.vehicle.type})',
              ),
              _buildPdfDetailRow('Date:', booking.date),
              _buildPdfDetailRow('Shift:', booking.shift),
              _buildPdfDetailRow('Start Time:', booking.startTime),
              _buildPdfDetailRow('End Time:', booking.endTime),
              _buildPdfDetailRow(
                'Total Amount:',
                '₹${booking.fullAmount.toStringAsFixed(2)}',
              ),
              _buildPdfDetailRow(
                'Advance Paid:',
                '₹${booking.advanceAmount.toStringAsFixed(2)}',
              ),
              _buildPdfDetailRow(
                'Pending Amount:',
                '₹${booking.pendingAmount.toStringAsFixed(2)}',
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'Description',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                booking.description.isEmpty ? '-' : booking.description,
                style: const pw.TextStyle(fontSize: 13),
              ),
              pw.SizedBox(height: 20),
              pw.Center(
                child: pw.Text(
                  'Thank you for your booking!',
                  style: const pw.TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      );

      // Save PDF to device (try external storage for visibility)
      Directory? dir;
      try {
        if (Platform.isAndroid) {
          dir = await getExternalStorageDirectory();
          if (dir == null) {
            debugPrint(
              'External storage directory not available, falling back to documents',
            );
            dir = await getApplicationDocumentsDirectory();
          }
        } else {
          dir = await getApplicationDocumentsDirectory();
        }
      } catch (e) {
        debugPrint('Error getting directory: $e');
        dir = await getApplicationDocumentsDirectory();
      }

      final file = File('${dir.path}/invoice_${invoice.invoiceNo}.pdf');
      debugPrint('Saving PDF to: ${file.path}');
      await file.writeAsBytes(await pdf.save());

      Get.snackbar(
        'Success',
        'Invoice downloaded to ${file.path}',
        snackPosition: SnackPosition.BOTTOM,
        // backgroundColor: isDark ? const Color(0xFF1F1F1F) : Colors.white,
        // colorText: isDark ? Colors.white : const Color(0xFF101827),
      );
    } catch (e, stackTrace) {
      debugPrint('Download error: $e\n$stackTrace');
      Get.snackbar(
        'Error',
        'Failed to download invoice: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Share the invoice as a PDF
  Future<void> _shareInvoice(
    BuildContext context,
    Booking booking,
    Invoice invoice,
  ) async {
    try {
      debugPrint('Starting invoice share for invoice: ${invoice.invoiceNo}');

      // Create PDF
      final pdf = pw.Document();
      pdf.addPage(
        pw.Page(
          build: (pw.Context context) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  'Invoice',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              _buildPdfDetailRow('Invoice No:', invoice.invoiceNo),
              _buildPdfDetailRow('Booking ID:', booking.id.toString()),
              _buildPdfDetailRow('Customer ID:', booking.customerId ?? '-'),
              _buildPdfDetailRow(
                'Vehicle:',
                '${booking.vehicle.name} (${booking.vehicle.type})',
              ),
              _buildPdfDetailRow('Date:', booking.date),
              _buildPdfDetailRow('Shift:', booking.shift),
              _buildPdfDetailRow('Start Time:', booking.startTime),
              _buildPdfDetailRow('End Time:', booking.endTime),
              _buildPdfDetailRow(
                'Total Amount:',
                '₹${booking.fullAmount.toStringAsFixed(2)}',
              ),
              _buildPdfDetailRow(
                'Advance Paid:',
                '₹${booking.advanceAmount.toStringAsFixed(2)}',
              ),
              _buildPdfDetailRow(
                'Pending Amount:',
                '₹${booking.pendingAmount.toStringAsFixed(2)}',
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'Description',
                style: pw.TextStyle(
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                booking.description.isEmpty ? '-' : booking.description,
                style: const pw.TextStyle(fontSize: 13),
              ),
              pw.SizedBox(height: 20),
              pw.Center(
                child: pw.Text(
                  'Thank you for your booking!',
                  style: const pw.TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      );

      // Save PDF temporarily for sharing
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/invoice_${invoice.invoiceNo}.pdf');
      debugPrint('Saving PDF for sharing to: ${file.path}');
      await file.writeAsBytes(await pdf.save());

      // Share the PDF
      debugPrint('Initiating share for PDF: ${file.path}');
      await Printing.sharePdf(
        bytes: await pdf.save(),
        filename: 'invoice_${invoice.invoiceNo}.pdf',
      );

      Get.snackbar(
        'Success',
        'Sharing invoice...',
        snackPosition: SnackPosition.BOTTOM,
        // backgroundColor: isDark ? const Color(0xFF1F1F1F) : Colors.white,
        // colorText: isDark ? Colors.white : const Color(0xFF101827),
      );
    } catch (e, stackTrace) {
      debugPrint('Share error: $e\n$stackTrace');
      Get.snackbar(
        'Error',
        'Failed to share invoice: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// Helper for PDF detail rows
  pw.Widget _buildPdfDetailRow(String label, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 4),
      child: pw.Row(
        children: [
          pw.Expanded(
            flex: 4,
            child: pw.Text(
              label,
              style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.Expanded(
            flex: 6,
            child: pw.Text(value, style: const pw.TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
