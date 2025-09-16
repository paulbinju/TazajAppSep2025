import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CounterProvider with ChangeNotifier {
  bool get show => isShow;

  bool isShow = false;
  int selectedId = 0;

  List<int> selectedIds = [];

  void clicked(int id) {
    // isClikced = !isClikced;
    isShow = selectedId == id ? false : true;

    selectedId = isShow == false ? 0 : id;

    notifyListeners();
  }
}
