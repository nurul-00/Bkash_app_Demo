import 'package:flutter/material.dart';

/// Holds the logged-in user's profile info and the on/off state of
/// every toggle-able "Transaction Feature" shown on the Profile screen.
/// Using ChangeNotifier + Provider so any widget that listens gets
/// rebuilt automatically whenever the profile changes.
class UserProvider extends ChangeNotifier {
  String _name = 'Nurul Islam';
  String _phone = '+880 1912 474177';
  bool _isVerified = true;
  double _balance = 8386.00;

  // Transaction feature toggles
  bool _oneTapTransaction = true;
  bool _bkashNfc = false;
  bool _touchFaceId = true;
  bool _notificationEnabled = true;

  String get name => _name;
  String get phone => _phone;
  bool get isVerified => _isVerified;
  double get balance => _balance;

  bool get oneTapTransaction => _oneTapTransaction;
  bool get bkashNfc => _bkashNfc;
  bool get touchFaceId => _touchFaceId;
  bool get notificationEnabled => _notificationEnabled;

  void updateProfile({String? name, String? phone}) {
    if (name != null && name.trim().isNotEmpty) _name = name.trim();
    if (phone != null && phone.trim().isNotEmpty) _phone = phone.trim();
    notifyListeners();
  }

  void toggleOneTapTransaction(bool value) {
    _oneTapTransaction = value;
    notifyListeners();
  }

  void toggleBkashNfc(bool value) {
    _bkashNfc = value;
    notifyListeners();
  }

  void toggleTouchFaceId(bool value) {
    _touchFaceId = value;
    notifyListeners();
  }

  void toggleNotification(bool value) {
    _notificationEnabled = value;
    notifyListeners();
  }
}
