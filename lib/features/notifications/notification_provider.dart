import 'package:flutter/material.dart';
import 'package:activate_learning_app/core/models/notification.dart';
import 'package:activate_learning_app/core/services/notification_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';
import 'package:activate_learning_app/core/utils/exceptions.dart';

class NotificationProvider extends ChangeNotifier {
  final NotificationService _service;
  List<AppNotification> _notifications = [];
  bool _isLoading = false;
  String? _error;

  NotificationProvider(this._service);

  List<AppNotification> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchNotifications(
    String userId, {
    int? page = 1,
    int? pageSize = 20,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.getUserNotifications(
        userId,
        page: page,
        pageSize: pageSize,
      );

      if (response.isSuccess) {
        _notifications = response.data!;
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.markNotificationAsRead(notificationId);

      if (response.isSuccess) {
        final updatedNotification = response.data!;
        _notifications = _notifications.map((n) =>
            n.id == notificationId ? updatedNotification : n).toList();
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> markAllAsRead(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.markAllAsRead(userId);

      if (response.isSuccess) {
        _notifications = _notifications.map((n) =>
            n.copyWith(isRead: true, readAt: DateTime.now())).toList();
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.deleteNotification(notificationId);

      if (response.isSuccess) {
        _notifications.removeWhere((n) => n.id == notificationId);
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteAllReadNotifications(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _service.deleteAllReadNotifications(userId);

      if (response.isSuccess) {
        _notifications.removeWhere((n) => n.isRead);
      } else {
        _error = response.error;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void resetNotifications() {
    _notifications = [];
    _error = null;
    notifyListeners();
  }
}
