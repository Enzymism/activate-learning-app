import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  bool _isAuthenticated = false;
  String? _userId;
  String? _email;

  bool get isAuthenticated => _isAuthenticated;
  String? get userId => _userId;
  String? get email => _email;

  void login(String email, String password) async {
    // TODO: Implement actual login logic
    _isAuthenticated = true;
    _email = email;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _userId = null;
    _email = null;
    notifyListeners();
  }
}