import 'package:flutter/material.dart';
class SelectedDateScreen extends StatelessWidget {
  final DateTime date;
  const SelectedDateScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final vehicles = [
      {
        "no": "OD-02-1234",
        "name": "Swift Dzire",
        "shift": "Day",
        "status": "Book Now",
      },
      {
        "no": "OD-02-4567",
        "name": "Innova Crysta",
        "shift": "Night",
        "status": "Already Booked",
      },
      {
        "no": "OD-05-7890",
        "name": "Bolero",
        "shift": "Day",
        "status": "Book Now",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Available Vehicles (${date.day}-${date.month}-${date.year})",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        itemCount: vehicles.length,
        itemBuilder: (context, index) {
          final v = vehicles[index];
          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                "${v['name']} (${v['no']})",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                "Shift: ${v['shift']}",
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
              trailing: ElevatedButton(
                onPressed: v['status'] == "Already Booked"
                    ? null
                    : () {
                        // Get.to(
                        //   () => VehicledetailScreen(
                        //     vehicleNo: '',
                        //     vehicleName: '',
                        //     shift: '',
                        //     price: '',
                        //     bookingDate: date,
                        //   ),
                        // );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: v['status'] == "Already Booked"
                      ? Colors.grey
                      : Colors.redAccent,
                ),
                child: Text(
                  v['status']!,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
