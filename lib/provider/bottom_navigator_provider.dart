import 'package:flutter/cupertino.dart';

class BottomNavProvider extends ChangeNotifier {
  int currentIndex = 0;

  void goToPage(int index) {
    currentIndex = index;
    notifyListeners();
  }
}