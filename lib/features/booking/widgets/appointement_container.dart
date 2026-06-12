import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cure_project_1/features/booking/models/booking_model.dart';
import 'package:flutter/material.dart';

class AppointmentsWidget extends StatelessWidget {
  const AppointmentsWidget({super.key, required this.bookingModel});
  final BookingModel bookingModel;
Future<void> _updateBookingStatus(BuildContext context, String newStatus) async {
  try {
    // 1. التأكد أولاً إن المستند معاه ID سليم ومقروء من Firestore
    if (bookingModel.docId == null || bookingModel.docId!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: Document ID is missing!'), backgroundColor: Colors.red),
      );
      return;
    }

    await FirebaseFirestore.instance
        .collection('bookings')
        .doc(bookingModel.docId) // استخدام الـ ID المباشر فوراً
        .update({'status': newStatus});

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Booking marked as $newStatus!'), 
          backgroundColor: newStatus == 'Completed' ? Colors.blue : Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }
}

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    if (bookingModel.status.toLowerCase() == 'upcoming') {
      statusColor = Colors.white;
    } else if (bookingModel.status.toLowerCase() == 'completed') {
      statusColor = Colors.white;
    } else {
      statusColor = Colors.white;
    }

    return Card(
      color: const Color(0xFF1E1E1E),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        
        title: Text(
          bookingModel.serviceName,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
        ),
        
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Text(
            "Day: ${bookingModel.selectedDay} | Duration: ${bookingModel.duration}",
            style: const TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ),
        
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  bookingModel.period,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  bookingModel.status,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: statusColor),
                ),
              ],
            ),
            
            if (bookingModel.status == 'Upcoming') ...[
              const SizedBox(width: 16),
              
              IconButton(
                icon: const Icon(Icons.check_circle_outline, color: Colors.white, size: 24),
                tooltip: 'Mark as Completed',
                onPressed: () => _updateBookingStatus(context, 'Completed'),
              ),
              
              IconButton(
                icon: const Icon(Icons.cancel_outlined, color: Colors.white, size: 24),
                tooltip: 'Cancel Booking',
                onPressed: () => _updateBookingStatus(context, 'Cancelled'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}