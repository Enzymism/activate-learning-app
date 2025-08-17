import 'package:activate_learning_app/core/models/notification.dart';
import 'package:activate_learning_app/core/repositories/notification_repository.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class NotificationService {
  final NotificationRepository _repository;

  NotificationService(this._repository);

  Future<ApiResponse<List<AppNotification>>> getUserNotifications(
    String userId, {
    int? page = 1,
    int? pageSize = 20,
  }) async {
    return await _repository.getUserNotifications(
      userId,
      page: page,
      pageSize: pageSize,
    );
  }

  Future<ApiResponse<AppNotification>> markNotificationAsRead(
    String notificationId,
  ) async {
    return await _repository.markNotificationAsRead(notificationId);
  }

  Future<ApiResponse<void>> markAllAsRead(
    String userId,
  ) async {
    return await _repository.markAllAsRead(userId);
  }

  Future<ApiResponse<void>> deleteNotification(
    String notificationId,
  ) async {
    return await _repository.deleteNotification(notificationId);
  }

  Future<ApiResponse<void>> deleteAllReadNotifications(
    String userId,
  ) async {
    return await _repository.deleteAllReadNotifications(userId);
  }
}
