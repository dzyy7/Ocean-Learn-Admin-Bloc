import 'environment.dart';

class ApiConfig {
  static String get baseUrl => EnvironmentConfig.baseUrl;
  static String get apiBaseUrl => EnvironmentConfig.apiBaseUrl;
  static Duration get requestTimeout => EnvironmentConfig.requestTimeout;

  static String get loginEndpoint => '$apiBaseUrl/admin/auth';
  
  static String get coursesEndpoint => '$apiBaseUrl/admin/courses';
  static String courseDetailEndpoint(String courseId) => '$apiBaseUrl/courses/$courseId';
  static String courseUpdateEndpoint(String courseId) => '$apiBaseUrl/admin/courses/$courseId';
  static String courseDeleteEndpoint(String courseId) => '$apiBaseUrl/admin/courses/$courseId';

  static String get subscriptionEndpoint => '$apiBaseUrl/admin/subscription/index';
  static String paymentDetailEndpoint(String id) => '$apiBaseUrl/payments/$id';
  static String get confirmPaymentEndpoint => '$apiBaseUrl/admin/subscription/confirm';
  static String proofImageEndpoint(String proofpath) => '$apiBaseUrl/$proofpath';

  static String get schedulesEndpoint => '$apiBaseUrl/schedules';

  static String attendancesEndpoint(String courseId) => '$apiBaseUrl/schedules/$courseId';

  static String get membersEndpoint => '$apiBaseUrl/admin/index';

  static String get fcmTokenEndpoint => '$apiBaseUrl/user/fcm-token';

  static String showAvatarEndpoint(String avatar) => '$apiBaseUrl/v1/avatar/$avatar';

  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static Map<String, String> headersWithAuth(String token) => {
    ...headers,
    'Authorization': 'Bearer $token',
  };

  // Log request (untuk debugging)
  static void logRequest(
    String method,
    String url, {
    Map<String, dynamic>? body,
  }) {
    if (EnvironmentConfig.isDebugMode) {
      print('🌐 API Request: $method $url');
      if (body != null) {
        print('📦 Body: $body');
      }
    }
  }

  // Log response (untuk debugging)
  static void logResponse(int statusCode, String url, {dynamic body}) {
    if (EnvironmentConfig.isDebugMode) {
      print('✅ API Response [$statusCode]: $url');
      if (body != null) {
        print('📦 Body: $body');
      }
    }
  }
}
