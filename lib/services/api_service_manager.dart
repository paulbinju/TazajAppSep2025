import 'package:tazaj/services/api_base_service.dart';
import 'package:tazaj/services/authentication_service.dart';
import 'package:tazaj/services/user_service.dart';
import 'package:tazaj/services/address_service.dart';
import 'package:tazaj/services/products_service.dart';
import 'package:tazaj/services/cart_service.dart';
import 'package:tazaj/services/orders_service.dart';
import 'package:tazaj/services/categories_service.dart';
import 'package:tazaj/services/sms_auth_service.dart';

/// Main API Service Manager that provides access to all API services
class ApiServiceManager {
  // Singleton pattern
  static final ApiServiceManager _instance = ApiServiceManager._internal();
  factory ApiServiceManager() => _instance;
  ApiServiceManager._internal();

  // Current user's auth token
  String? _authToken;
  String? _currentUserId;

  // Service access - all methods are static, so we access them directly

  // Auth token management
  void setAuthToken(String? token) {
    _authToken = token;
  }

  String? get authToken => _authToken;

  void setCurrentUserId(String? userId) {
    _currentUserId = userId;
  }

  String? get currentUserId => _currentUserId;

  void clearAuth() {
    _authToken = null;
    _currentUserId = null;
  }

  // Helper methods for common operations

  /// Complete login flow
  Future<Map<String, dynamic>> loginUser(String email, String password) async {
    final response = await AuthenticationService.loginUser(email, password);
    
    if (response['success']) {
      // Extract and store auth token and user ID from response
      final userData = response['data']['user'] ?? response['data'];
      if (userData['uid'] != null) {
        setCurrentUserId(userData['uid']);
      }
      if (userData['token'] != null) {
        setAuthToken(userData['token']);
      }
    }
    
    return response;
  }

  /// Complete registration flow
  Future<Map<String, dynamic>> registerUser(String email, String password) async {
    final response = await AuthenticationService.registerUser(email, password);
    
    if (response['success']) {
      // Extract and store auth token and user ID from response
      final userData = response['data']['user'] ?? response['data'];
      if (userData['uid'] != null) {
        setCurrentUserId(userData['uid']);
      }
      if (userData['token'] != null) {
        setAuthToken(userData['token']);
      }
    }
    
    return response;
  }

  /// Logout user
  Future<void> logoutUser() async {
    clearAuth();
    // You can add additional logout logic here
  }

  /// Get user profile with current user ID
  Future<Map<String, dynamic>> getCurrentUserProfile() async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await UserService.getUserProfile(_currentUserId!, authToken: _authToken);
  }

  /// Update current user profile
  Future<Map<String, dynamic>> updateCurrentUserProfile(Map<String, dynamic> profileData) async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await UserService.updateUserProfile(_currentUserId!, profileData, authToken: _authToken);
  }

  /// Get current user's cart
  Future<Map<String, dynamic>> getCurrentUserCart() async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await CartService.getUserCart(_currentUserId!, authToken: _authToken);
  }

  /// Add product to current user's cart
  Future<Map<String, dynamic>> addToCurrentUserCart(String productId, int quantity) async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await CartService.addToCart(_currentUserId!, productId, quantity, authToken: _authToken);
  }

  /// Get current user's orders
  Future<Map<String, dynamic>> getCurrentUserOrders({int page = 1, int limit = 10}) async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await OrdersService.getUserOrders(
      uid: _currentUserId!,
      page: page,
      limit: limit,
      authToken: _authToken,
    );
  }

  /// Get current user's addresses
  Future<Map<String, dynamic>> getCurrentUserAddresses() async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await AddressService.getUserAddresses(_currentUserId!, authToken: _authToken);
  }

  /// Add address to current user
  Future<Map<String, dynamic>> addAddressToCurrentUser(Map<String, dynamic> addressData) async {
    if (_currentUserId == null) {
      return {
        'success': false,
        'message': 'No user ID available. Please login first.',
      };
    }
    return await AddressService.addAddress(_currentUserId!, addressData, authToken: _authToken);
  }

  /// Check if user is logged in
  bool get isLoggedIn => _authToken != null && _currentUserId != null;

  /// Get current user ID
  String? get userId => _currentUserId;
}

// Global instance for easy access
final apiService = ApiServiceManager();
