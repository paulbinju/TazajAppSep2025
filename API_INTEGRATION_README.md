# Tazaj API Integration - Complete Documentation

This document provides comprehensive documentation for all API endpoints integrated into the Tazaj Flutter application.

## 📋 Table of Contents

1. [Overview](#overview)
2. [API Services Structure](#api-services-structure)
3. [Authentication Services](#authentication-services)
4. [User Management Services](#user-management-services)
5. [Address Management Services](#address-management-services)
6. [Products Services](#products-services)
7. [Cart Management Services](#cart-management-services)
8. [Orders Services](#orders-services)
9. [Categories Services](#categories-services)
10. [SMS Authentication Services](#sms-authentication-services)
11. [Usage Examples](#usage-examples)
12. [Error Handling](#error-handling)

## 🎯 Overview

The Tazaj Flutter app now includes a complete API integration system with all endpoints from the Postman collection. The system is organized into modular services for easy maintenance and usage.

### Base URL
```
https://us-central1-tazaj-f2cf6.cloudfunctions.net
```

## 🏗️ API Services Structure

### Core Files:
- `lib/services/api_base_service.dart` - Base HTTP operations
- `lib/services/api_service_manager.dart` - Main service manager
- `lib/services/authentication_service.dart` - Authentication endpoints
- `lib/services/user_service.dart` - User management endpoints
- `lib/services/address_service.dart` - Address management endpoints
- `lib/services/products_service.dart` - Products endpoints
- `lib/services/cart_service.dart` - Cart management endpoints
- `lib/services/orders_service.dart` - Orders endpoints
- `lib/services/categories_service.dart` - Categories endpoints
- `lib/services/sms_auth_service.dart` - SMS authentication endpoints

### Global Access:
```dart
import 'package:tazaj/services/api_service_manager.dart';

// Use the global instance
final apiService = ApiServiceManager();
```

## 🔐 Authentication Services

### Login User
```dart
final response = await apiService.loginUser('user@example.com', 'password123');
```

### Register User
```dart
final response = await apiService.registerUser('newuser@example.com', 'password123');
```

### Send Password Reset Email
```dart
final response = await AuthenticationService.sendPasswordResetEmail('user@example.com');
```

### Confirm Password Reset
```dart
final response = await AuthenticationService.confirmPasswordReset('oob_code', 'new_password');
```

### Add Admin Role (Admin Only)
```dart
final response = await AuthenticationService.addAdminRole('admin@example.com', authToken: 'token');
```

### Delete User By Email (Admin Only)
```dart
final response = await AuthenticationService.deleteUserByEmail('user@example.com', authToken: 'token');
```

## 👤 User Management Services

### Get User Profile
```dart
final response = await apiService.getCurrentUserProfile();
// or
final response = await UserService.getUserProfile('user_id', authToken: 'token');
```

### Update User Profile
```dart
final profileData = {
  'firstName': 'John',
  'lastName': 'Doe',
  'phoneNumber': '+1234567890',
};
final response = await apiService.updateCurrentUserProfile(profileData);
```

### Get User Stats
```dart
final response = await UserService.getUserStats('user_id', authToken: 'token');
```

### Delete User Account
```dart
final response = await UserService.deleteUserAccount('user_id', 'password', authToken: 'token');
```

## 📍 Address Management Services

### Get User Addresses
```dart
final response = await apiService.getCurrentUserAddresses();
// or
final response = await AddressService.getUserAddresses('user_id', authToken: 'token');
```

### Add New Address
```dart
final addressData = AddressService.createAddressData(
  name: 'John Doe',
  phoneNumber: '+1234567890',
  street: '123 Main St',
  city: 'New York',
  state: 'NY',
  postalCode: '10001',
  country: 'USA',
);
final response = await apiService.addAddressToCurrentUser(addressData);
```

### Update Address
```dart
final response = await AddressService.updateAddress(
  'user_id',
  'address_id',
  {'street': '456 Oak Ave'},
  authToken: 'token',
);
```

### Delete Address
```dart
final response = await AddressService.deleteAddress('user_id', 'address_id', authToken: 'token');
```

### Set Default Address
```dart
final response = await AddressService.setDefaultAddress('user_id', 'address_id', authToken: 'token');
```

## 🛍️ Products Services

### Get All Products
```dart
final response = await ProductsService.getAllProducts(
  page: 1,
  limit: 20,
  categoryId: 'fruits',
  brandId: 'brand_id',
  searchQuery: 'apple',
  minPrice: 1.0,
  maxPrice: 50.0,
  sortBy: 'createdAt',
  sortOrder: 'desc',
);
```

### Get Product By ID
```dart
final response = await ProductsService.getProductById('product_id');
```

### Search Products
```dart
final response = await ProductsService.searchProducts(
  query: 'apple',
  limit: 10,
  categoryId: 'fruits',
);
```

### Get Featured Products
```dart
final response = await ProductsService.getFeaturedProducts(limit: 10);
```

### Get Products By Category
```dart
final response = await ProductsService.getProductsByCategory(
  categoryId: 'fruits',
  page: 1,
  limit: 20,
);
```

### Get Products By Brand
```dart
final response = await ProductsService.getProductsByBrand(
  brandId: 'brand_id',
  page: 1,
  limit: 20,
);
```

## 🛒 Cart Management Services

### Get User Cart
```dart
final response = await apiService.getCurrentUserCart();
// or
final response = await CartService.getUserCart('user_id', authToken: 'token');
```

### Add To Cart
```dart
final response = await apiService.addToCurrentUserCart('product_id', 2);
// or
final response = await CartService.addToCart('user_id', 'product_id', 2, authToken: 'token');
```

### Update Cart Item Quantity
```dart
final response = await CartService.updateCartItemQuantity('user_id', 'product_id', 3, authToken: 'token');
```

### Remove From Cart
```dart
final response = await CartService.removeFromCart('user_id', 'product_id', authToken: 'token');
```

### Clear Cart
```dart
final response = await CartService.clearCart('user_id', authToken: 'token');
```

### Helper Methods
```dart
// Increment cart item
final response = await CartService.incrementCartItem('user_id', 'product_id', authToken: 'token');

// Decrement cart item
final response = await CartService.decrementCartItem('user_id', 'product_id', authToken: 'token');
```

## 📦 Orders Services

### Get User Orders
```dart
final response = await apiService.getCurrentUserOrders(page: 1, limit: 10);
// or
final response = await OrdersService.getUserOrders(
  uid: 'user_id',
  page: 1,
  limit: 10,
  authToken: 'token',
);
```

### Get Order By ID
```dart
final response = await OrdersService.getOrderById(
  uid: 'user_id',
  orderId: 'order_id',
  authToken: 'token',
);
```

### Create Order
```dart
final shippingAddress = OrdersService.createShippingAddress(
  name: 'John Doe',
  street: '123 Main St',
  city: 'New York',
  state: 'NY',
  postalCode: '10001',
  country: 'USA',
  phoneNumber: '+1234567890',
);

final orderData = OrdersService.createOrderData(
  shippingAddress: shippingAddress,
  paymentMethod: 'credit_card',
  specialInstructions: 'Please deliver in the morning',
);

final response = await OrdersService.createOrder(
  uid: 'user_id',
  orderData: orderData,
  authToken: 'token',
);
```

### Cancel Order
```dart
final response = await OrdersService.cancelOrder(
  uid: 'user_id',
  orderId: 'order_id',
  reason: 'Changed my mind',
  authToken: 'token',
);
```

### Track Order
```dart
final response = await OrdersService.trackOrder(
  uid: 'user_id',
  orderId: 'order_id',
  authToken: 'token',
);
```

## 📂 Categories Services

### Get All Categories
```dart
final response = await CategoriesService.getAllCategories();
```

### Get Category By ID
```dart
final response = await CategoriesService.getCategoryById('category_id');
```

### Search Categories
```dart
final response = await CategoriesService.searchCategories('search_term');
```

### Create Category (Admin Only)
```dart
final response = await CategoriesService.createCategory(
  name: 'Fruits',
  description: 'Fresh fruits and vegetables',
  imageUrl: 'https://example.com/fruits.jpg',
  authToken: 'token',
);
```

### Update Category (Admin Only)
```dart
final response = await CategoriesService.updateCategory(
  categoryId: 'category_id',
  name: 'Updated Category Name',
  description: 'Updated Description',
  authToken: 'token',
);
```

### Delete Category (Admin Only)
```dart
final response = await CategoriesService.deleteCategory(
  categoryId: 'category_id',
  authToken: 'token',
);
```

## 📱 SMS Authentication Services

### Send OTP
```dart
final phoneNumber = SmsAuthService.formatPhoneNumber('1234567890');
final response = await SmsAuthService.sendOtp(phoneNumber);
```

### Verify OTP
```dart
final phoneNumber = SmsAuthService.formatPhoneNumber('1234567890');
final response = await SmsAuthService.verifyOtp(phoneNumber, '123456');
```

### Helper Methods
```dart
// Format phone number
String formatted = SmsAuthService.formatPhoneNumber('1234567890');

// Validate phone number
bool isValid = SmsAuthService.isValidPhoneNumber('+1234567890');

// Validate OTP
bool isValidOtp = SmsAuthService.isValidOtp('123456');
```

## 💡 Usage Examples

### Complete Shopping Workflow
```dart
import 'package:tazaj/examples/api_usage_examples.dart';

// Run complete shopping workflow
await ApiUsageExamples.completeShoppingWorkflow();
```

### Individual Examples
```dart
// Login
await ApiUsageExamples.loginExample();

// Get products
await ApiUsageExamples.getAllProductsExample();

// Add to cart
await ApiUsageExamples.addToCartExample();

// Get user profile
await ApiUsageExamples.getUserProfileExample();
```

## ⚠️ Error Handling

All API services return a standardized response format:

```dart
{
  'success': true/false,
  'data': {...}, // Response data (if success)
  'message': 'Success/Error message',
  'error': 'Error details (if any)',
  'statusCode': 200, // HTTP status code
}
```

### Example Error Handling
```dart
try {
  final response = await apiService.loginUser('user@example.com', 'password123');
  
  if (response['success']) {
    // Handle success
    print('Login successful: ${response['data']}');
  } else {
    // Handle error
    print('Login failed: ${response['message']}');
  }
} catch (e) {
  // Handle network/other errors
  print('Error: $e');
}
```

## 🔧 Configuration

### Authentication Token Management
The API service manager automatically handles authentication tokens:

```dart
// Check if user is logged in
bool isLoggedIn = apiService.isLoggedIn;

// Get current user ID
String? userId = apiService.userId;

// Get auth token
String? token = apiService.authToken;

// Logout
await apiService.logoutUser();
```

### Base Service Configuration
The base service handles:
- HTTP requests (GET, POST, PUT, DELETE)
- Authentication headers
- Response parsing
- Error handling
- Network error handling

## 📝 Notes

1. **Authentication Required**: Most endpoints require authentication. Use the `authToken` parameter for protected endpoints.

2. **User ID Management**: The service manager automatically stores and uses the current user ID after login.

3. **Error Handling**: Always check the `success` field in responses and handle errors appropriately.

4. **Network Errors**: The services handle network errors gracefully and return appropriate error messages.

5. **Admin Endpoints**: Some endpoints require admin privileges. These are clearly marked in the documentation.

## 🚀 Getting Started

1. Import the service manager:
```dart
import 'package:tazaj/services/api_service_manager.dart';
```

2. Use the global instance:
```dart
final apiService = ApiServiceManager();
```

3. Start with authentication:
```dart
final response = await apiService.loginUser('email', 'password');
```

4. Use other services as needed:
```dart
final products = await ProductsService.getAllProducts();
final cart = await apiService.getCurrentUserCart();
```

The API integration is now complete and ready for use in your Tazaj Flutter application!
