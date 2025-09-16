import 'package:tazaj/services/api_base_service.dart';

class AuthenticationService {
  /// Login user with email and password
  static Future<Map<String, dynamic>> loginUser(String email, String password) async {
    return await ApiBaseService.post(
      'authentication-loginUser',
      {
        'email': email.trim(),
        'password': password,
      },
    );
  }

  /// Register new user
  static Future<Map<String, dynamic>> registerUser(String email, String password) async {
    return await ApiBaseService.post(
      'authentication-registerUser',
      {
        'email': email.trim(),
        'password': password,
      },
    );
  }

  /// Send password reset email
  static Future<Map<String, dynamic>> sendPasswordResetEmail(String email) async {
    return await ApiBaseService.post(
      'authentication-sendPasswordResetEmail',
      {
        'email': email.trim(),
      },
    );
  }

  /// Test API connectivity
  static Future<Map<String, dynamic>> testApiConnection() async {
    return await ApiBaseService.get('test-endpoint');
  }

  /// Confirm password reset with OOB code
  static Future<Map<String, dynamic>> confirmPasswordReset(String oobCode, String newPassword) async {
    return await ApiBaseService.post(
      'authentication-confirmPasswordReset',
      {
        'oobCode': oobCode,
        'newPassword': newPassword,
      },
    );
  }

  /// Add admin role to user (requires admin privileges)
  static Future<Map<String, dynamic>> addAdminRole(String email, {String? authToken}) async {
    return await ApiBaseService.post(
      'authentication-addAdminRole',
      {
        'email': email.trim(),
      },
      authToken: authToken,
    );
  }

  /// Delete user by email (requires admin privileges)
  static Future<Map<String, dynamic>> deleteUserByEmail(String email, {String? authToken}) async {
    return await ApiBaseService.post(
      'authentication-deleteUserByEmail',
      {
        'email': email.trim(),
      },
      authToken: authToken,
    );
  }
}
