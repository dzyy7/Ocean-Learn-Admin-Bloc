import 'package:http/http.dart' as http;
import 'package:ocean_learn_admin_bloc/services/storgae_service.dart';
import 'dart:convert';
import 'dart:async';
import '../config/api_config.dart';

class ApiService {
  final StorageService storageService;

  ApiService({required this.storageService});

  // GET request
  Future<Map<String, dynamic>> get(String endpoint) async {
    try {
      final token = storageService.getToken();
      final headers = token != null
          ? ApiConfig.headersWithAuth(token)
          : ApiConfig.headers;

      ApiConfig.logRequest('GET', endpoint);

      final response = await http
          .get(
            Uri.parse(endpoint),
            headers: headers,
          )
          .timeout(ApiConfig.requestTimeout);

      ApiConfig.logResponse(response.statusCode, endpoint, body: response.body);

      return _handleResponse(response);
    } on TimeoutException {
      throw ApiException('Connection timeout');
    } catch (e) {
      throw ApiException('Request failed: ${e.toString()}');
    }
  }

  // POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    bool requiresAuth = false,
  }) async {
    try {
      final token = storageService.getToken();
      final headers = requiresAuth && token != null
          ? ApiConfig.headersWithAuth(token)
          : ApiConfig.headers;

      ApiConfig.logRequest('POST', endpoint, body: body);

      final response = await http
          .post(
            Uri.parse(endpoint),
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.requestTimeout);

      ApiConfig.logResponse(response.statusCode, endpoint, body: response.body);

      return _handleResponse(response);
    } on TimeoutException {
      throw ApiException('Connection timeout');
    } catch (e) {
      throw ApiException('Request failed: ${e.toString()}');
    }
  }

  // PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
    bool requiresAuth = true,
  }) async {
    try {
      final token = storageService.getToken();
      final headers = requiresAuth && token != null
          ? ApiConfig.headersWithAuth(token)
          : ApiConfig.headers;

      ApiConfig.logRequest('PUT', endpoint, body: body);

      final response = await http
          .put(
            Uri.parse(endpoint),
            headers: headers,
            body: body != null ? jsonEncode(body) : null,
          )
          .timeout(ApiConfig.requestTimeout);

      ApiConfig.logResponse(response.statusCode, endpoint, body: response.body);

      return _handleResponse(response);
    } on TimeoutException {
      throw ApiException('Connection timeout');
    } catch (e) {
      throw ApiException('Request failed: ${e.toString()}');
    }
  }

  // DELETE request
  Future<Map<String, dynamic>> delete(String endpoint) async {
    try {
      final token = storageService.getToken();
      final headers = token != null
          ? ApiConfig.headersWithAuth(token)
          : ApiConfig.headers;

      ApiConfig.logRequest('DELETE', endpoint);

      final response = await http
          .delete(
            Uri.parse(endpoint),
            headers: headers,
          )
          .timeout(ApiConfig.requestTimeout);

      ApiConfig.logResponse(response.statusCode, endpoint, body: response.body);

      return _handleResponse(response);
    } on TimeoutException {
      throw ApiException('Connection timeout');
    } catch (e) {
      throw ApiException('Request failed: ${e.toString()}');
    }
  }

  // Handle response
  Map<String, dynamic> _handleResponse(http.Response response) {
    final statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      // Success
      return jsonDecode(response.body);
    } else if (statusCode == 401) {
      // Unauthorized - token expired
      throw UnauthorizedException('Session expired. Please login again.');
    } else if (statusCode == 403) {
      // Forbidden
      throw ApiException('Access denied');
    } else if (statusCode == 404) {
      // Not found
      throw ApiException('Resource not found');
    } else if (statusCode >= 500) {
      // Server error
      throw ApiException('Server error. Please try again later.');
    } else {
      // Other errors
      throw ApiException('Request failed with status: $statusCode');
    }
  }
}

// Custom exceptions
class ApiException implements Exception {
  final String message;
  ApiException(this.message);

  @override
  String toString() => message;
}

class UnauthorizedException implements Exception {
  final String message;
  UnauthorizedException(this.message);

  @override
  String toString() => message;
}