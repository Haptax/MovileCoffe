//detales del pedido

import 'package:flutter/material.dart';

class OrderProvider with ChangeNotifier {
  String _orderDetails = '';

  String get orderDetails => _orderDetails;

  void setOrderDetails(String orderDetails) {
    _orderDetails = orderDetails;
    notifyListeners();
  }
}
