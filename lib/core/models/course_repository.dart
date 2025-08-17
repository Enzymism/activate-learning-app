class CourseRepository {
  final ApiService _apiService;

  CourseRepository(this._apiService);

  Future<ApiResponse<List<CourseModel>>> getCourses() async {
    final response = await _apiService.get('/courses');
    if (response.isSuccess) {
      return ApiResponse.success(
        (response.data as List)
            .map((c) => CourseModel.fromJson(c))
            .toList(),
      );
    }
    return ApiResponse.error(response.error);
  }

  Future<ApiResponse<CourseModel>> getCourse(String id) async {
    final response = await _apiService.get('/courses/$id');
    if (response.isSuccess) {
      return ApiResponse.success(CourseModel.fromJson(response.data));
    }
    return ApiResponse.error(response.error);
  }
}