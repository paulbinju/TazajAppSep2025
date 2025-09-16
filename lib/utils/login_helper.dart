import 'package:tazaj/services/customer_login_service.dart';

/// Helper class for login-related operations
class LoginHelper {
  
  /// Example function showing how to login a customer
  static Future<void> loginCustomer() async {
    try {
      final response = await CustomerLoginService.loginCustomer(
        'customer@example.com',
        'password123'
      );
      
      if (response['success']) {
        // Store user data
        final userData = response['user'];
        
        // Navigate to customer dashboard (you can replace with your navigation)
        // Get.offAllNamed('/customer-dashboard');
        
        print('Customer logged in: ${userData['profile']?['fullName'] ?? 'Unknown'}');
        print('Points: ${userData['profile']?['points'] ?? 'N/A'}');
        print('Orders: ${userData['orders']?.length ?? 0}');
        print('Addresses: ${userData['addresses']?.length ?? 0}');
      } else {
        print('Login failed: ${response['message']}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  /// Check if user is currently logged in
  static bool isUserLoggedIn() {
    return CustomerLoginService.isLoggedIn();
  }

  /// Get current user data
  static Map<String, dynamic>? getCurrentUserData() {
    return CustomerLoginService.getUserData();
  }

  /// Logout current user
  static Future<bool> logoutUser() async {
    return await CustomerLoginService.logoutCustomer();
  }

  /// Example function to handle user profile data
  static void handleUserProfile(Map<String, dynamic> userData) {
    final profile = userData['profile'];
    final orders = userData['orders'];
    final addresses = userData['addresses'];

    if (profile != null) {
      print('User Profile:');
      print('- Full Name: ${profile['fullName'] ?? 'N/A'}');
      print('- Email: ${profile['email'] ?? 'N/A'}');
      print('- Points: ${profile['points'] ?? 'N/A'}');
      print('- Phone: ${profile['phone'] ?? 'N/A'}');
    }

    if (orders != null) {
      print('Orders: ${orders.length}');
      for (int i = 0; i < orders.length; i++) {
        final order = orders[i];
        print('  Order ${i + 1}: ${order['orderId'] ?? 'N/A'} - ${order['status'] ?? 'N/A'}');
      }
    }

    if (addresses != null) {
      print('Addresses: ${addresses.length}');
      for (int i = 0; i < addresses.length; i++) {
        final address = addresses[i];
        print('  Address ${i + 1}: ${address['street'] ?? 'N/A'}, ${address['city'] ?? 'N/A'}');
      }
    }
  }
}
