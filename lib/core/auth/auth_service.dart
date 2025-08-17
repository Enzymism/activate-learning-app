class AuthService {
  final ApiService _apiService;
  final SecureStorage _storage;

  AuthService(this._apiService, this._storage);

  Future<ApiResponse<User>> login(String email, String password) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.baseUrl}${Constants.authEndpoint}/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.isSuccess) {
        final token = response.data['token'];
        final user = User.fromJson(response.data['user']);
        return ApiResponse.success(user, token: token);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
    }
  }

  Future<ApiResponse<User>> register(
    String email,
    String password,
    String firstName,
    String lastName,
  ) async {
    try {
      final response = await _apiService.post<dynamic>(
        '${Constants.baseUrl}${Constants.authEndpoint}/register',
        data: {
          'email': email,
          'password': password,
          'firstName': firstName,
          'lastName': lastName,
        },
      );

      if (response.isSuccess) {
        final token = response.data['token'];
        final user = User.fromJson(response.data['user']);
        return ApiResponse.success(user, token: token);
      }
      return ApiResponse.error(response.error);
    } catch (e) {
      return ApiResponse.error(e.toString());
      return ApiResponse.success(UserModel.fromJson(response.data['user']));
    }

    return ApiResponse.error(response.error);
  }
}