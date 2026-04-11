import 'package:dio/dio.dart';

import '../config/app_config.dart';

/// Single place for HTTP calls to the **backend** repo.
/// Auth tokens: add an interceptor later when login exists.
class ApiClient {
  ApiClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: AppConfig.apiBaseUrl,
                connectTimeout: const Duration(seconds: 15),
                receiveTimeout: const Duration(seconds: 30),
                headers: {'Content-Type': 'application/json'},
              ),
            );

  final Dio _dio;

  Dio get raw => _dio;
}
