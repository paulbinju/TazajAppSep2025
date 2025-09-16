import 'package:tazaj/services/api_base_service.dart';

class CustomerLoginService {
  /// Login customer with email and password
  static Future<Map<String, dynamic>> loginCustomer(String email, String password) async {
    final response = await ApiBaseService.post(
      'authentication-loginUser',
      {
        'email': email.trim(),
        'password': password,
      },
    );

    if (response['success']) {
      final responseData = response['data'];
      return {
        'success': true,
        'user': responseData['user'] ?? responseData['data'] ?? responseData,
        'message': responseData['message'] ?? 'Login successful',
      };
    } else {
      return response;
    }
  }

  /// Logout customer
  static Future<bool> logoutCustomer() async {
    try {
      // Clear stored user data
      // You can add SharedPreferences or other storage clearing here
      return true;
    } catch (e) {
      print('Logout error: $e');
      return false;
    }
  }

  /// Check if user is logged in
  static bool isLoggedIn() {
    // You can add logic to check if user data exists in storage
    // For now, returning false as placeholder
    return false;
  }

  /// Get stored user data
  static Map<String, dynamic>? getUserData() {
    // You can add logic to retrieve user data from storage
    // For now, returning null as placeholder
    return null;
  }
}
