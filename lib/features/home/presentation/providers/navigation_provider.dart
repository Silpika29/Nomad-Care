import 'package:flutter_riverpod/flutter_riverpod.dart';

enum HomeTab { home, clinics, trips, profile }

class NavigationNotifier extends Notifier<HomeTab> {
  @override
  HomeTab build() {
    return HomeTab.home;
  }

  void setTab(HomeTab tab) {
    state = tab;
  }
}

final homeTabProvider = NotifierProvider<NavigationNotifier, HomeTab>(() {
  return NavigationNotifier();
});

class BookingData {
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final String clinicName;

  BookingData({
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    required this.clinicName,
  });
}

class BookingsNotifier extends Notifier<List<BookingData>> {
  @override
  List<BookingData> build() {
    return [
      BookingData(
        doctorName: 'Dr. Sofia Mendes',
        specialty: 'General Practitioner',
        date: 'Wednesday, July 8',
        time: '10:00 AM',
        clinicName: 'Lisbon Central Clinic',
      ),
    ];
  }

  void addBooking(BookingData booking) {
    state = [...state, booking];
  }

  void removeBooking(int index) {
    state = List<BookingData>.from(state)..removeAt(index);
  }
}

// Manage user's appointments state
final bookingsProvider = NotifierProvider<BookingsNotifier, List<BookingData>>(() {
  return BookingsNotifier();
});
