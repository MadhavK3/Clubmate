import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:smart_club_hub/utils/constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  late Dio _dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Public getter to expose the storage instance (THE FIX)
  FlutterSecureStorage get storage => _storage;

  void initialize() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    // Add interceptors
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add auth token to requests
        final token = await _storage.read(key: AppConstants.userTokenKey);
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        // Handle token expiration
        if (error.response?.statusCode == 401) {
          await _storage.delete(key: AppConstants.userTokenKey);
          await _storage.delete(key: AppConstants.userDataKey);
        }
        handler.next(error);
      },
    ));
  }

  // Authentication Methods
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await _dio.post(
        AppConstants.authEndpoint + '/login',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['session'] != null && data['session']['access_token'] != null) {
          await _storage.write(key: AppConstants.userTokenKey, value: data['session']['access_token']);
          await _storage.write(key: AppConstants.userDataKey, value: jsonEncode(data['user']));
        }
        return data;
      }
      throw Exception('Login failed');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> signup({
    required String email,
    required String password,
    required String name,
    required String role,
    List<String> skills = const [],
  }) async {
    try {
      final response = await _dio.post(
        AppConstants.authEndpoint + '/signup',
        data: {
          'email': email,
          'password': password,
          'name': name,
          'role': role,
          'skills': skills,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['session'] != null && data['session']['access_token'] != null) {
          await _storage.write(key: AppConstants.userTokenKey, value: data['session']['access_token']);
          await _storage.write(key: AppConstants.userDataKey, value: jsonEncode(data['user']));
        }
        return data;
      }
      throw Exception('Signup failed');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post(AppConstants.authEndpoint + '/logout');
    } catch (e) {
      // Continue with logout even if API call fails
    } finally {
      await _storage.delete(key: AppConstants.userTokenKey);
      await _storage.delete(key: AppConstants.userDataKey);
    }
  }

  // Media Methods (New)

  Future<Map<String, dynamic>> getProfileImageUrl() async {
    try {
      final response = await _dio.get(AppConstants.mediaEndpoint + '/profile_image');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> uploadProfileImage(File file) async {
    try {
      String fileName = file.path.split(Platform.pathSeparator).last;

      FormData formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(
          file.path,
          filename: fileName,
        ),
      });

      final response = await _dio.post(
        AppConstants.mediaEndpoint + '/profile_image',
        data: formData,
        options: Options(
          headers: {
            'Content-Type': 'multipart/form-data',
          },
        ),
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> deleteProfileImage() async {
    try {
      final response = await _dio.delete(AppConstants.mediaEndpoint + '/profile_image');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // User Methods
  Future<Map<String, dynamic>> getUserProfile() async {
    try {
      final response = await _dio.get(AppConstants.usersEndpoint + '/profile');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> updateUserSkills(List<String> skills) async {
    try {
      await _dio.patch(
        '${AppConstants.usersEndpoint}/skills',
        data: {'skills': skills},
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getUserClubs() async {
    try {
      final response = await _dio.get(AppConstants.usersEndpoint + '/clubs');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Club Methods
  Future<Map<String, dynamic>> createClub({
    required String name,
    required String description,
  }) async {
    try {
      final response = await _dio.post(
        AppConstants.clubsEndpoint + '/',
        data: {
          'name': name,
          'description': description,
        },
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getClubMembers(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.clubsEndpoint + '/$clubId/members');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> joinClub(String clubId) async {
    try {
      await _dio.post(AppConstants.clubsEndpoint + '/$clubId/join');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Task Methods
  Future<List<Map<String, dynamic>>> getTasks(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.tasksEndpoint + '/$clubId/tasks');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createTask(String clubId, Map<String, dynamic> taskData) async {
    try {
      final response = await _dio.post(
        AppConstants.tasksEndpoint + '/$clubId/tasks',
        data: taskData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateTask(String clubId, String taskId, Map<String, dynamic> taskData) async {
    try {
      final response = await _dio.put(
        AppConstants.tasksEndpoint + '/$clubId/tasks/$taskId',
        data: taskData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Map<String, dynamic>>> getAIRecommendations(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.tasksEndpoint + '/$clubId/recommendations');
      return List<Map<String, dynamic>>.from(response.data['recommendations']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getClubAnalytics(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.tasksEndpoint + '/$clubId/analytics');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Event Methods (will be added to backend)
  Future<List<Map<String, dynamic>>> getEvents(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.eventsEndpoint + '/$clubId');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createEvent(String clubId, Map<String, dynamic> eventData) async {
    try {
      final response = await _dio.post(
        AppConstants.eventsEndpoint + '/$clubId',
        data: eventData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> updateEvent(String clubId, String eventId, Map<String, dynamic> eventData) async {
    try {
      final response = await _dio.put(
        AppConstants.eventsEndpoint + '/$clubId/$eventId',
        data: eventData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Finance Methods (will be added to backend)
  Future<List<Map<String, dynamic>>> getFinanceRecords(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.financeEndpoint + '/$clubId');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> createFinanceRecord(String clubId, Map<String, dynamic> financeData) async {
    try {
      final response = await _dio.post(
        AppConstants.financeEndpoint + '/$clubId',
        data: financeData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getFinanceAnalytics(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.financeEndpoint + '/$clubId/analytics');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Alumni Methods (will be added to backend)
  Future<List<Map<String, dynamic>>> getAlumniMentors() async {
    try {
      final response = await _dio.get(AppConstants.alumniEndpoint + '/mentors');
      return List<Map<String, dynamic>>.from(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> requestAlumniConnection(Map<String, dynamic> requestData) async {
    try {
      final response = await _dio.post(
        AppConstants.alumniEndpoint + '/connect',
        data: requestData,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // AI Methods (will be added to backend)
  Future<Map<String, dynamic>> getAIEventSuggestions(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.aiEndpoint + '/event-suggestions/$clubId');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

    Future<String> getAIChatResponse(String clubId, String message) async {
    try {
      final response = await _dio.post(
        '${AppConstants.aiEndpoint}/chat/$clubId',
        data: {'message': message},
      );
      return response.data['response'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getAIGrowthInsights(String clubId) async {
    try {
      final response = await _dio.get(AppConstants.aiEndpoint + '/growth-insights/$clubId');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> getEngagementAnalytics(String clubId) async {
    try {
      final response = await _dio.get('${AppConstants.aiEndpoint}/engagement-insights/$clubId');
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Utility Methods
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(key: AppConstants.userTokenKey);
    return token != null;
  }

  Future<Map<String, dynamic>?> getCurrentUser() async {
    final userData = await _storage.read(key: AppConstants.userDataKey);
    if (userData != null) {
      return jsonDecode(userData);
    }
    return null;
  }

  Exception _handleError(DioException error) {
    String message = 'An error occurred';

    if (error.response != null) {
      final data = error.response?.data;
      if (data is Map<String, dynamic> && data.containsKey('detail')) {
        message = data['detail'].toString();
      } else {
        message = 'Server error: ${error.response?.statusCode}';
      }
    } else if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      message = 'Connection timeout. Please check your internet connection.';
    } else if (error.type == DioExceptionType.connectionError) {
      message = 'Connection error. Please check your internet connection.';
    }

    return Exception(message);
  }
}