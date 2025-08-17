import 'package:activate_learning_app/core/models/notification.dart';
import 'package:activate_learning_app/core/services/api_service.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class NotificationRepository {
  final ApiService _apiService;

  NotificationRepository(this._apiService);

  Future<ApiResponse<List<AppNotification>>> getUserNotifications(
    String userId, {
    int? page = 1,
    int? pageSize = 20,
  }) async {
    try {
      final response = await _apiService.get<List<dynamic>>(
        '${Constants.notificationsEndpoint}/user/$userId',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
        },
      );

      if (response.isSuccess) {
        final notifications = (response.data as List)
            .map((json) => AppNotification.fromJson(json))
            .toList();
        return ApiResponse.success(notifications);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<AppNotification>> markNotificationAsRead(
    String notificationId,
  ) async {
    try {
      final response = await _apiService.put<dynamic>(
        '${Constants.notificationsEndpoint}/$notificationId/read',
      );

      if (response.isSuccess) {
        return ApiResponse.success(AppNotification.fromJson(response.data));
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<void>> markAllAsRead(
    String userId,
  ) async {
    try {
      final response = await _apiService.put<dynamic>(
        '${Constants.notificationsEndpoint}/user/$userId/read-all',
      );

      if (response.isSuccess) {
        return ApiResponse.success(null);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<void>> deleteNotification(
    String notificationId,
  ) async {
    try {
      final response = await _apiService.delete<dynamic>(
        '${Constants.notificationsEndpoint}/$notificationId',
      );

      if (response.isSuccess) {
        return ApiResponse.success(null);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<void>> deleteAllReadNotifications(
    String userId,
  ) async {
    try {
      final response = await _apiService.delete<dynamic>(
        '${Constants.notificationsEndpoint}/user/$userId/read',
      );

      if (response.isSuccess) {
        return ApiResponse.success(null);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }
}
