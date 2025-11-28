enum Environment {
  production,
}

class EnvironmentConfig {
  // Set current environment (bisa diganti saat build)
  static const Environment currentEnvironment = Environment.production;
  
  // Get base URL based on environment
  static String get baseUrl {
    switch (currentEnvironment) {
      case Environment.production:
        return 'https://api.momentumoceanlearn.com';
    }
  }
  
  static const String apiVersion = '/api/v1';
  
  // Full API base URL
  static String get apiBaseUrl => '$baseUrl$apiVersion';
  
  // Debug mode
  static bool get isDebugMode => currentEnvironment != Environment.production;
  
  // Request timeout
  static Duration get requestTimeout {
    return currentEnvironment == Environment.production
        ? const Duration(seconds: 30) 
        : const Duration(seconds: 10);
  }
}