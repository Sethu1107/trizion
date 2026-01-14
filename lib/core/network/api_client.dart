import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Basic Dio Provider
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  dio.options.baseUrl = 'https://api.mock.com'; // Mock URL
  dio.options.connectTimeout = const Duration(seconds: 5);
  dio.options.receiveTimeout = const Duration(seconds: 3);

  // Add interceptors if needed
  dio.interceptors.add(LogInterceptor(responseBody: true));

  return dio;
});

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  // Generic GET method
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return _dio.get(path, queryParameters: queryParameters);
  }

  // Generic POST method
  Future<Response> post(String path, {dynamic data}) async {
    return _dio.post(path, data: data);
  }
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.read(dioProvider));
});
