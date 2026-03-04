import 'package:flutter/material.dart';

class AppNotification {
  final String title;
  final String message;
  final DateTime timestamp;
  final bool isRead;

  AppNotification({
    required this.title,
    required this.message,
    DateTime? timestamp,
    this.isRead = false,
  }) : timestamp = timestamp ?? DateTime.now();

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      title: title,
      message: message,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationProvider extends ChangeNotifier {
  final List<AppNotification> _notifications = [];
  bool _notificationsEnabled = true;

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  bool get notificationsEnabled => _notificationsEnabled;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  /// Toggle notification preference
  void setNotificationsEnabled(bool enabled) {
    _notificationsEnabled = enabled;
    notifyListeners();
  }

  /// Add a new notification
  void addNotification(String message, {String title = "Notification"}) {
    _notifications.insert(
      0,
      AppNotification(title: title, message: message),
    );
    notifyListeners();
  }

  /// Mark all notifications as read
  void markAllRead() {
    for (int i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
    notifyListeners();
  }

  /// Mark one notification as read
  void markRead(int index) {
    if (index >= 0 && index < _notifications.length) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      notifyListeners();
    }
  }

  /// Remove one notification
  void removeNotification(int index) {
    if (index >= 0 && index < _notifications.length) {
      _notifications.removeAt(index);
      notifyListeners();
    }
  }

  /// Clear all notifications
  void clearAll() {
    _notifications.clear();
    notifyListeners();
  }
}
