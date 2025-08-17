class ApiResponse<T> {
  final bool isSuccess;
  final T? data;
  final String? error;
  final String? token;

  ApiResponse._(this.isSuccess, this.data, this.error, this.token);

  factory ApiResponse.success(T data, {String? token}) {
    return ApiResponse._(true, data, null, token);
  }

  factory ApiResponse.error(String error) {
    return ApiResponse._(false, null, error, null);
  }

  @override
  String toString() {
    return 'ApiResponse{isSuccess: $isSuccess, data: $data, error: $error, token: $token}';
  }
}
