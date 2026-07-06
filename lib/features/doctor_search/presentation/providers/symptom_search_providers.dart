import 'package:flutter_riverpod/flutter_riverpod.dart';

class SymptomSearchNotifier extends Notifier<String> {
  @override
  String build() {
    return 'Fever';
  }

  void setQuery(String value) {
    state = value;
  }
}

final symptomSearchProvider = NotifierProvider<SymptomSearchNotifier, String>(() {
  return SymptomSearchNotifier();
});

class SelectedDateNotifier extends Notifier<String> {
  @override
  String build() {
    return 'Mon 12 Aug';
  }

  void setDate(String value) {
    state = value;
  }
}

final selectedDateProvider = NotifierProvider<SelectedDateNotifier, String>(() {
  return SelectedDateNotifier();
});

class SelectedTimeNotifier extends Notifier<String> {
  @override
  String build() {
    return '10:00';
  }

  void setTime(String value) {
    state = value;
  }
}

final selectedTimeProvider = NotifierProvider<SelectedTimeNotifier, String>(() {
  return SelectedTimeNotifier();
});
