import 'package:flutter/material.dart';

class RideSummaryViewModel extends ChangeNotifier {
  String _noteToDriver = '';
  int _travelTime = 15;
  double _price = 12.36;

  String get noteToDriver => _noteToDriver;
  int get travelTime => _travelTime;
  double get price => _price;

  void setNote(String value) {
    _noteToDriver = value;
    notifyListeners();
  }

  void calculatePrice({required int distanceKm}) {
    _price = 4.3 + (distanceKm * 0.8);
    _travelTime = distanceKm * 3;
    notifyListeners();
  }
}
