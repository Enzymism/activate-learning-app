import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:activate_learning_app/core/utils/constants.dart';
import 'package:activate_learning_app/core/utils/exceptions.dart';
import 'package:activate_learning_app/core/utils/api_response.dart';

class ApiService {
  final Dio _dio;
  final FlutterSecureStorage _storage;

  ApiService()
      : _dio = Dio(BaseOptions(
          baseUrl: Constants.baseUrl,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
        )),
        _storage = const FlutterSecureStorage();

  Future<String?> getToken() async {
    return await _storage.read(key: Constants.tokenKey);
  }

  Future<void> setToken(String token) async {
    await _storage.write(key: Constants.tokenKey, value: token);
  }

  Future<void> clearToken() async {
    await _storage.delete(key: Constants.tokenKey);
  }

  Future<ApiResponse<T>> get<T>(String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final token = await getToken();
      if (token != null) {
        headers ??= {};
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<T>> post<T>(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final token = await getToken();
      if (token != null) {
        headers ??= {};
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<T>> put<T>(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final token = await getToken();
      if (token != null) {
        headers ??= {};
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<T>> delete<T>(
    String path, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final token = await getToken();
      if (token != null) {
        headers ??= {};
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );

      return ApiResponse.success(response.data);
    } on DioException catch (e) {
      return _handleDioError(e);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  ApiResponse<T> _handleDioError<T>(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return ApiResponse.error(Constants.networkError);
    }

    if (e.response != null) {
      final response = e.response!;
      switch (response.statusCode) {
        case 401:
          return ApiResponse.error(Constants.unauthorized);
        case 404:
          return ApiResponse.error(Constants.serverError);
        case 422:
          return ApiResponse.error('Validation failed');
        default:
          return ApiResponse.error(response.data['message'] ??
              response.statusMessage ??
              Constants.serverError);
      }
    }

    return ApiResponse.error(e.message ?? 'Unknown error');
  }
}