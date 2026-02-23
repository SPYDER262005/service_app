import 'package:flutter/foundation.dart';

class UserSession extends ChangeNotifier {
  static final UserSession _instance = UserSession._internal();
  factory UserSession() => _instance;
  UserSession._internal();

  String? _userEmail;
  String? _userName;

  String get userEmail => _userEmail ?? 'prathamesh@example.com';
  String get userName => _userName ?? 'Prathamesh Renose';
  bool get isLoggedIn => _userEmail != null;

  void login(String email) {
    _userEmail = email;
    _userName = _extractNameFromEmail(email);
    notifyListeners();
  }

  void logout() {
    _userEmail = null;
    _userName = null;
    notifyListeners();
  }

  String _extractNameFromEmail(String email) {
    final username = email.split('@')[0];
    final parts = username.split('.');
    if (parts.length >= 2) {
      return '${_capitalize(parts[0])} ${_capitalize(parts[1])}';
    }
    return _capitalize(username);
  }

  String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }
}
