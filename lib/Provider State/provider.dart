import 'package:flutter/foundation.dart';

class CounterProvider with ChangeNotifier {
  int countValue = 0;
  int get getCounterValue => countValue;
  void incrementCounterValue() {
    countValue++;
    notifyListeners();
  }
}
