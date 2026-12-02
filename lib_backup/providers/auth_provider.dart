import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  String? _username;
  String? _role; // Operator / Supervisor / Manajer
  bool _isLoggedIn = false;

  String? get username => _username;
  String? get role => _role;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> login(String username, String password, String role) async {
    await Future.delayed(const Duration(milliseconds: 800)); // simulasi API
    if (username.isNotEmpty && password.length >= 4) {
      _username = username;
      _role = role;
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void logout() {
    _username = null;
    _role = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}