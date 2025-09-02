import 'package:flutter/material.dart';

class LoginViewModel extends ChangeNotifier {
  String _email = '';
  String _password = '';

  String get email => _email;
  String get password => _password;

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  bool get isValid => _email.isNotEmpty && _password.isNotEmpty;

  Future<bool> login() async {
    await Future.delayed(const Duration(seconds: 1));
    return _email == "test@mail.com" && _password == "1234";
  }
}
