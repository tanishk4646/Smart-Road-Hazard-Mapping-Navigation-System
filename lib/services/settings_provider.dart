import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  // Theme/App Preferences default values
  bool _isDarkMode = true;
  String _language = 'English';
  bool _notificationsEnabled = true;
  bool _autoDetection = false;
  bool _locationAccess = true;
  bool _dataSharing = true;

  // Detection Preferences default values
  String _detectionSensitivity = 'High';
  bool _showConfidence = true;
  bool _soundAlerts = true;
  bool _vibrationAlerts = false;
  bool _saveDetectionHistory = true;

  // Additional Preferences with defaults
  String _fontSize = 'Medium';
  bool _cameraStoragePermissions = true;
  bool _privacyMode = false;

  // Smart Features default values
  bool _voiceCommand = false;
  String _notificationSound = 'Default';
  List<String> _notificationSounds = ['Default', 'Chime', 'Alert', 'Bell'];
  bool _autoUpdateCheck = true;

  // Constructor loads saved prefs
  SettingsProvider() {
    _loadPreferences();
  }

  // Getters
  bool get isDarkMode => _isDarkMode;
  String get language => _language;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get autoDetection => _autoDetection;
  bool get locationAccess => _locationAccess;
  bool get dataSharing => _dataSharing;

  String get detectionSensitivity => _detectionSensitivity;
  bool get showConfidence => _showConfidence;
  bool get soundAlerts => _soundAlerts;
  bool get vibrationAlerts => _vibrationAlerts;
  bool get saveDetectionHistory => _saveDetectionHistory;

  String get fontSize => _fontSize;
  bool get cameraStoragePermissions => _cameraStoragePermissions;
  bool get privacyMode => _privacyMode;

  bool get voiceCommand => _voiceCommand;
  String get notificationSound => _notificationSound;
  List<String> get notificationSounds => _notificationSounds;
  bool get autoUpdateCheck => _autoUpdateCheck;

  // Load prefs async
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('dark_mode') ?? _isDarkMode;
    _language = prefs.getString('language') ?? _language;
    _notificationsEnabled =
        prefs.getBool('notifications_enabled') ?? _notificationsEnabled;
    _autoDetection = prefs.getBool('auto_detection') ?? _autoDetection;
    _locationAccess = prefs.getBool('location_access') ?? _locationAccess;
    _dataSharing = prefs.getBool('data_sharing') ?? _dataSharing;
    _detectionSensitivity =
        prefs.getString('detection_sensitivity') ?? _detectionSensitivity;
    _showConfidence = prefs.getBool('show_confidence') ?? _showConfidence;
    _soundAlerts = prefs.getBool('sound_alerts') ?? _soundAlerts;
    _vibrationAlerts = prefs.getBool('vibration_alerts') ?? _vibrationAlerts;
    _saveDetectionHistory =
        prefs.getBool('save_detection_history') ?? _saveDetectionHistory;
    _fontSize = prefs.getString('font_size') ?? _fontSize;
    _cameraStoragePermissions = prefs.getBool('camera_storage_permissions') ??
        _cameraStoragePermissions;
    _privacyMode = prefs.getBool('privacy_mode') ?? _privacyMode;
    _voiceCommand = prefs.getBool('voice_command') ?? _voiceCommand;
    _notificationSound =
        prefs.getString('notification_sound') ?? _notificationSound;
    _autoUpdateCheck = prefs.getBool('auto_update_check') ?? _autoUpdateCheck;
    notifyListeners();
  }

  // Setters async with notifyListeners() and persistence
  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('dark_mode', value);
    notifyListeners();
  }

  Future<void> setLanguage(String value) async {
    _language = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', value);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool value) async {
    _notificationsEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', value);
    notifyListeners();
  }

  Future<void> setAutoDetection(bool value) async {
    _autoDetection = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auto_detection', value);
    notifyListeners();
  }

  Future<void> setLocationAccess(bool value) async {
    _locationAccess = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('location_access', value);
    notifyListeners();
  }

  Future<void> setDataSharing(bool value) async {
    _dataSharing = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('data_sharing', value);
    notifyListeners();
  }

  Future<void> setDetectionSensitivity(String value) async {
    _detectionSensitivity = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('detection_sensitivity', value);
    notifyListeners();
  }

  Future<void> setShowConfidence(bool value) async {
    _showConfidence = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('show_confidence', value);
    notifyListeners();
  }

  Future<void> setSoundAlerts(bool value) async {
    _soundAlerts = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('sound_alerts', value);
    notifyListeners();
  }

  Future<void> setVibrationAlerts(bool value) async {
    _vibrationAlerts = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('vibration_alerts', value);
    notifyListeners();
  }

  Future<void> setSaveDetectionHistory(bool value) async {
    _saveDetectionHistory = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('save_detection_history', value);
    notifyListeners();
  }

  Future<void> setFontSize(String value) async {
    _fontSize = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('font_size', value);
    notifyListeners();
  }

  Future<void> setCameraStoragePermissions(bool value) async {
    _cameraStoragePermissions = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('camera_storage_permissions', value);
    notifyListeners();
  }

  Future<void> setPrivacyMode(bool value) async {
    _privacyMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('privacy_mode', value);
    notifyListeners();
  }

  Future<void> setVoiceCommand(bool value) async {
    _voiceCommand = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('voice_command', value);
    notifyListeners();
  }

  Future<void> setNotificationSound(String value) async {
    _notificationSound = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notification_sound', value);
    notifyListeners();
  }

  Future<void> setAutoUpdateCheck(bool value) async {
    _autoUpdateCheck = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('auto_update_check', value);
    notifyListeners();
  }
}
