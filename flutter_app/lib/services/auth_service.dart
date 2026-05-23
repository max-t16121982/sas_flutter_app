import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../core/api_config.dart';

class AuthResult {
  const AuthResult.success(this.token)
      : error = null,
        isSuccess = true;

  const AuthResult.failure(this.error)
      : token = null,
        isSuccess = false;

  final bool isSuccess;
  final String? token;
  final String? error;
}

class AuthService {
  AuthService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConfig.baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
            headers: {'Content-Type': 'application/json'},
          ),
        ),
        _storage = const FlutterSecureStorage();

  final Dio _dio;
  final FlutterSecureStorage _storage;

  Future<AuthResult> register({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
        },
      );
      final token = response.data?['token'] as String?;
      if (token == null) {
        return const AuthResult.failure('Registration failed. Please try again.');
      }
      await _storage.write(key: 'auth_token', value: token);
      return AuthResult.success(token);
    } on DioException catch (e) {
      return AuthResult.failure(_messageFromDio(e));
    }
  }

  Future<AuthResult> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/login',
        data: {
          'email': email,
          'password': password,
        },
      );
      final token = response.data?['token'] as String?;
      if (token == null) {
        return const AuthResult.failure('Login failed. Please try again.');
      }
      await _storage.write(key: 'auth_token', value: token);
      return AuthResult.success(token);
    } on DioException catch (e) {
      return AuthResult.failure(_messageFromDio(e));
    }
  }

  String _messageFromDio(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String && message.isNotEmpty) {
        return message;
      }
      if (message is List) {
        return message.map((item) => item.toString()).join('\n');
      }
    }

    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout) {
      return 'Cannot reach server. Start the backend (npm run start:dev).';
    }

    return 'Something went wrong. Please try again.';
  }
}
