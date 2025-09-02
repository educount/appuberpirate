import 'package:flutter/material.dart';

enum RideType { car, moto }

class ChooseRideViewModel extends ChangeNotifier {
  RideType _selectedRide = RideType.car;
  String _pickup = '';
  String _destination = '';

  RideType get selectedRide => _selectedRide;
  String get pickup => _pickup;
  String get destination => _destination;

  void selectRide(RideType type) {
    _selectedRide = type;
    notifyListeners();
  }

  void setPickup(String value) {
    _pickup = value;
    notifyListeners();
  }

  void setDestination(String value) {
    _destination = value;
    notifyListeners();
  }

  bool get canConfirm =>
      _pickup.isNotEmpty && _destination.isNotEmpty;
}
