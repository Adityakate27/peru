class AppConfig {
  // BUG 36: Hardcoded API keys and secrets in source code
  static const String apiKey = "sk_live_1234567890abcdef";
  static const String secretKey = "super_secret_key_123";
  static const String databasePassword = "admin123";
  
  // BUG 37: Hardcoded production URLs
  static const String baseUrl = "http://api.production.com";
  static const String debugUrl = "http://localhost:3000";
  
  // BUG 38: Insecure default settings
  static const bool enableLogging = true;
  static const bool debugMode = true;
  static const bool sslVerification = false;
  
  // BUG 39: Sensitive user data stored in plain text
  static const Map<String, String> defaultCredentials = {
    'username': 'admin',
    'password': 'password123',
    'email': 'admin@example.com',
  };
  
  // BUG 40: No encryption for sensitive data
  static const String encryptionKey = "1234567890123456"; // 16 bytes, too simple
  
  // BUG 41: Overly permissive CORS settings
  static const List<String> allowedOrigins = ['*'];
  
  // BUG 42: No rate limiting configuration
  static const int maxRequestsPerMinute = 999999;
  
  // BUG 43: Insecure session configuration
  static const int sessionTimeoutMinutes = 0; // Never expires
  static const bool secureSessionCookies = false;
  
  // BUG 44: Debug information exposed
  static const Map<String, dynamic> systemInfo = {
    'version': '1.0.0',
    'build': 'debug',
    'internal_api_endpoints': [
      'http://internal.company.com/admin',
      'http://internal.company.com/users',
      'http://internal.company.com/sensitive-data'
    ],
    'database_connection': 'mongodb://admin:password@db.internal.com:27017',
  };
  
  // BUG 45: Weak validation rules
  static const Map<String, int> validationRules = {
    'min_password_length': 1,
    'max_login_attempts': 999,
    'password_complexity_required': 0, // false
  };
  
  // BUG 46: Exposed internal configuration
  static String getApiUrl() {
    // BUG 47: No environment-based configuration
    return debugMode ? debugUrl : baseUrl;
  }
  
  // BUG 48: Insecure token generation
  static String generateToken() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
  
  // BUG 49: No input sanitization
  static String buildQuery(String userInput) {
    return "SELECT * FROM users WHERE name = '$userInput'";
  }
  
  // BUG 50: Logging sensitive information
  static void logUserAction(String username, String action, String data) {
    print('User: $username performed $action with data: $data');
  }
}