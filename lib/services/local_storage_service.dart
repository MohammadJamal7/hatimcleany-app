import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static final LocalStorageService _instance = LocalStorageService._internal();
  late SharedPreferences _prefs;

  factory LocalStorageService() {
    return _instance;
  }

  LocalStorageService._internal();

  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Privacy Policy
  Future<bool> hasAcceptedPrivacyPolicy() async {
    return _prefs.getBool('privacy_policy_accepted') ?? false;
  }

  Future<void> setPrivacyPolicyAccepted(bool accepted) async {
    await _prefs.setBool('privacy_policy_accepted', accepted);
  }

  // Language
  Future<String> getLanguage() async {
    return _prefs.getString('language') ?? 'en';
  }

  Future<void> setLanguage(String language) async {
    await _prefs.setString('language', language);
  }

  // User Preferences
  Future<void> saveUserEmail(String email) async {
    await _prefs.setString('user_email', email);
  }

  Future<String?> getUserEmail() async {
    return _prefs.getString('user_email');
  }

  Future<void> clearUserData() async {
    await _prefs.remove('user_email');
  }

  // Dark Mode
  Future<bool> isDarkMode() async {
    return _prefs.getBool('dark_mode') ?? false;
  }

  Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool('dark_mode', isDark);
  }

  // Clear all preferences
  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
