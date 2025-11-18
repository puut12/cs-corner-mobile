import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _username;
  int? _userId;

  String? get username => _username;
  int? get userId => _userId;
  bool get isLoggedIn => _username != null && _userId != null;

  void login(String username, int userId) {
    _username = username;
    _userId = userId;
    notifyListeners();
  }

  void logout() {
    _username = null;
    _userId = null;
    notifyListeners();
  }
}