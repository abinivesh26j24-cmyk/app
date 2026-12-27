import 'package:flutter/material.dart';

/// Shared reactive store for the signed-in user's profile details and
/// app preferences (theme mode, privacy alerts, weekly digest, app lock).
class UserSettingsStore extends ChangeNotifier {
  UserSettingsStore._();

  static final UserSettingsStore instance = UserSettingsStore._();

  String _displayName = 'Alex Rivera';
  String _email = 'alex@traceva.app';
  ThemeMode _themeMode = ThemeMode.system;
  bool _privacyAlerts = true;
  bool _weeklyDigest = true;
  bool _appLock = false;

  String get displayName => _displayName;
  String get email => _email;
  ThemeMode get themeMode => _themeMode;
  bool get privacyAlerts => _privacyAlerts;
  bool get weeklyDigest => _weeklyDigest;
  bool get appLock => _appLock;

  String get initials {
    final parts = _displayName.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'T';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateProfile({String? displayName, String? email}) {
    var changed = false;
    if (displayName != null &&
        displayName.trim().isNotEmpty &&
        displayName.trim() != _displayName) {
      _displayName = displayName.trim();
      changed = true;
    }
    if (email != null &&
        email.trim().isNotEmpty &&
        email.trim() != _email) {
      _email = email.trim();
      changed = true;
    }
    if (changed) notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setPrivacyAlerts(bool value) {
    if (_privacyAlerts == value) return;
    _privacyAlerts = value;
    notifyListeners();
  }

  void setWeeklyDigest(bool value) {
    if (_weeklyDigest == value) return;
    _weeklyDigest = value;
    notifyListeners();
  }

  void setAppLock(bool value) {
    if (_appLock == value) return;
    _appLock = value;
    notifyListeners();
  }
}
