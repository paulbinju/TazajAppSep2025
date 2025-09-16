import 'package:tazaj/services/api_base_service.dart';

class OrdersService {
  /// Get user orders
  static Future<Map<String, dynamic>> getUserOrders({
    required String uid,
    int page = 1,
    int limit = 10,
    String? authToken,
  }) async {
    return await ApiBaseService.post(
      'orders-getUserOrders',
      {
        'uid': uid,
        'page': page,
        'limit': limit,
      },
      authToken: authToken,
    );
  }

  /// Get order by ID
  static Future<Map<String, dynamic>> getOrderById({
    required String uid,
    required String orderId,
    String? authToken,
  }) async {
    return await ApiBaseService.post(
      'orders-getOrderById',
      {
        'uid': uid,
        'orderId': orderId,
      },
      authToken: authToken,
    );
  }

  /// Create new order
  static Future<Map<String, dynamic>> createOrder({
    required String uid,
    required Map<String, dynamic> orderData,
    String? authToken,
  }) async {
    return await ApiBaseService.post(
      'orders-createOrder',
      {
        'uid': uid,
        'orderData': orderData,
      },
      authToken: authToken,
    );
  }

  /// Cancel order
  static Future<Map<String, dynamic>> cancelOrder({
    required String uid,
    required String orderId,
    required String reason,
    String? authToken,
  }) async {
    return await ApiBaseService.post(
      'orders-cancelOrder',
      {
        'uid': uid,
        'orderId': orderId,
        'reason': reason,
      },
      authToken: authToken,
    );
  }

  /// Track order
  static Future<Map<String, dynamic>> trackOrder({
    required String uid,
    required String orderId,
    String? authToken,
  }) async {
    return await ApiBaseService.post(
      'orders-trackOrder',
      {
        'uid': uid,
        'orderId': orderId,
      },
      authToken: authToken,
    );
  }

  /// Helper method to create order data
  static Map<String, dynamic> createOrderData({
    required Map<String, dynamic> shippingAddress,
    required String paymentMethod,
    String? specialInstructions,
  }) {
    final orderData = <String, dynamic>{
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
    };

    if (specialInstructions != null) {
      orderData['specialInstructions'] = specialInstructions;
    }

    return orderData;
  }

  /// Helper method to create shipping address
  static Map<String, dynamic> createShippingAddress({
    required String name,
    required String street,
    required String city,
    required String state,
    required String postalCode,
    required String country,
    String? phoneNumber,
  }) {
    final address = <String, dynamic>{
      'name': name,
      'street': street,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
    };

    if (phoneNumber != null) {
      address['phoneNumber'] = phoneNumber;
    }

    return address;
  }
}
