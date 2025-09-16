import 'package:tazaj/services/api_base_service.dart';

class CartService {
  /// Get user cart
  static Future<Map<String, dynamic>> getUserCart(String uid, {String? authToken}) async {
    return await ApiBaseService.post(
      'cart-getUserCart',
      {
        'uid': uid,
      },
      authToken: authToken,
    );
  }

  /// Add product to cart
  static Future<Map<String, dynamic>> addToCart(
    String uid, 
    String productId, 
    int quantity, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'cart-addToCart',
      {
        'uid': uid,
        'productId': productId,
        'quantity': quantity,
      },
      authToken: authToken,
    );
  }

  /// Update cart item quantity
  static Future<Map<String, dynamic>> updateCartItemQuantity(
    String uid, 
    String productId, 
    int quantity, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'cart-updateCartItemQuantity',
      {
        'uid': uid,
        'productId': productId,
        'quantity': quantity,
      },
      authToken: authToken,
    );
  }

  /// Remove item from cart
  static Future<Map<String, dynamic>> removeFromCart(
    String uid, 
    String productId, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'cart-removeFromCart',
      {
        'uid': uid,
        'productId': productId,
      },
      authToken: authToken,
    );
  }

  /// Clear entire cart
  static Future<Map<String, dynamic>> clearCart(String uid, {String? authToken}) async {
    return await ApiBaseService.post(
      'cart-clearCart',
      {
        'uid': uid,
      },
      authToken: authToken,
    );
  }

  /// Helper method to increment cart item quantity
  static Future<Map<String, dynamic>> incrementCartItem(
    String uid, 
    String productId, 
    {String? authToken}
  ) async {
    // First get current cart to find current quantity
    final cartResponse = await getUserCart(uid, authToken: authToken);
    if (!cartResponse['success']) return cartResponse;

    final cartData = cartResponse['data'];
    final items = cartData['items'] ?? [];
    
    // Find the item and get current quantity
    int currentQuantity = 1;
    for (final item in items) {
      if (item['productId'] == productId) {
        currentQuantity = (item['quantity'] ?? 0) + 1;
        break;
      }
    }

    return await updateCartItemQuantity(uid, productId, currentQuantity, authToken: authToken);
  }

  /// Helper method to decrement cart item quantity
  static Future<Map<String, dynamic>> decrementCartItem(
    String uid, 
    String productId, 
    {String? authToken}
  ) async {
    // First get current cart to find current quantity
    final cartResponse = await getUserCart(uid, authToken: authToken);
    if (!cartResponse['success']) return cartResponse;

    final cartData = cartResponse['data'];
    final items = cartData['items'] ?? [];
    
    // Find the item and get current quantity
    int currentQuantity = 0;
    for (final item in items) {
      if (item['productId'] == productId) {
        currentQuantity = (item['quantity'] ?? 1) - 1;
        break;
      }
    }

    // If quantity becomes 0 or less, remove the item
    if (currentQuantity <= 0) {
      return await removeFromCart(uid, productId, authToken: authToken);
    }

    return await updateCartItemQuantity(uid, productId, currentQuantity, authToken: authToken);
  }
}
