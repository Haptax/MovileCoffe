import 'package:flutter/material.dart';

import 'package:flutter/foundation.dart';

class OrderProvider with ChangeNotifier {
  String? _orderDetails;

  String? get orderDetails => _orderDetails;

  void setOrderDetails(String details) {
    _orderDetails = details;
    notifyListeners();
  }
}