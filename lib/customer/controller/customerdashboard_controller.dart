import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomerDashboardController extends GetxController {
  var upcomingBooking = ''.obs;
  var upcomingBookingDate = ''.obs;
  var upcomingBookingLocation = ''.obs;

  var selectedDate = Rxn<DateTime>();
  var selectedShift = ''.obs;
  var recentActivities = <Map<String, String>>[].obs;
  var isLoading = false.obs;
  var focusedDate = DateTime.now().obs;
  var showCalendarPrompt = true.obs;
  var availableMonths = <DateTime>[].obs;

  @override
  void onInit() async {
    super.onInit();
    // Initialize available months (current month + next 3 months, normalized to first day)
    final now = DateTime.now();
    availableMonths.addAll([
      DateTime(now.year, now.month, 1),
      DateTime(now.year, now.month + 1, 1),
      DateTime(now.year, now.month + 2, 1),
      DateTime(now.year, now.month + 3, 1),
    ]);

    // Load last focused month from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    showCalendarPrompt.value = prefs.getBool('showCalendarPrompt') ?? true;
    final savedMonth = prefs.getString('lastFocusedMonth');
    if (savedMonth != null) {
      focusedDate.value = DateTime.parse(savedMonth);
    } else {
      focusedDate.value = DateTime(now.year, now.month, 1);
    }

   

  }

  Future<void> hideCalendarPrompt() async {
    showCalendarPrompt.value = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('showCalendarPrompt', false);
  }

  void setSelectedDate(DateTime date) {
    selectedDate.value = date;
    upcomingBookingDate.value = '${date.day}/${date.month}/${date.year}';
    hideCalendarPrompt();
  }

  void setSelectedShift(String shift) {
    selectedShift.value = shift;
  }

  void addBooking(String vehicleName, String date, String shift, String price) {
    recentActivities.add({
      'vehicleName': vehicleName,
      'date': date,
      'shift': shift,
      'price': price,
      'status': 'Booked',
    });
    upcomingBooking.value = vehicleName;
    upcomingBookingDate.value = date;
    upcomingBookingLocation.value = 'Location TBD';
  }

  void jumpToMonth(DateTime month) async {
    focusedDate.value = DateTime(month.year, month.month, 1);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      'lastFocusedMonth',
      focusedDate.value.toIso8601String(),
    );
  }

  List<String>? parseShiftTime(String shift) {
    final RegExp timeRegExp = RegExp(r'\((\d{2}:\d{2})-(\d{2}:\d{2})\)');
    final match = timeRegExp.firstMatch(shift);
    if (match != null) {
      return [match.group(1)!, match.group(2)!];
    }
    return null;
  }
}
