import 'package:flutter/material.dart';

class BookingsManager {
  static final BookingsManager _instance = BookingsManager._internal();
  static BookingsManager get instance => _instance;

  BookingsManager._internal();

  final ValueNotifier<List<Map<String, dynamic>>> bookingsNotifier =
      ValueNotifier([]);

  void addBooking({
    required String title,
    required IconData icon,
    required DateTime date,
    required String time,
    String providerName = "Best Available Professional",
  }) {
    final newBooking = {
      'title': title,
      'icon': icon,
      'time': date,
      'timeSlot': time,
      'provider': providerName,
      'status': 'Confirmed',
    };
    bookingsNotifier.value = [newBooking, ...bookingsNotifier.value];
  }

  List<Map<String, dynamic>> get bookings => bookingsNotifier.value;
}
