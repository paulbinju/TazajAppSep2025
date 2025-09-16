import 'package:tazaj/services/api_service_manager.dart';

/// Comprehensive examples of how to use all API services
class ApiUsageExamples {
  
  // ===== AUTHENTICATION EXAMPLES =====
  
  /// Example: Login user
  static Future<void> loginExample() async {
    try {
      final response = await apiService.loginUser('user@example.com', 'password123');
      
      if (response['success']) {
        print('Login successful!');
        print('User ID: ${apiService.userId}');
        print('Auth Token: ${apiService.authToken}');
      } else {
        print('Login failed: ${response['message']}');
      }
    } catch (e) {
      print('Error during login: $e');
    }
  }

  /// Example: Register user
  static Future<void> registerExample() async {
    try {
      final response = await apiService.registerUser('newuser@example.com', 'password123');
      
      if (response['success']) {
        print('Registration successful!');
        print('User ID: ${apiService.userId}');
      } else {
        print('Registration failed: ${response['message']}');
      }
    } catch (e) {
      print('Error during registration: $e');
    }
  }

  /// Example: Send password reset email
  static Future<void> passwordResetExample() async {
    try {
      final response = await apiService.auth.sendPasswordResetEmail('user@example.com');
      
      if (response['success']) {
        print('Password reset email sent successfully!');
      } else {
        print('Failed to send password reset email: ${response['message']}');
      }
    } catch (e) {
      print('Error sending password reset email: $e');
    }
  }

  // ===== USER MANAGEMENT EXAMPLES =====

  /// Example: Get user profile
  static Future<void> getUserProfileExample() async {
    try {
      final response = await apiService.getCurrentUserProfile();
      
      if (response['success']) {
        final profile = response['data'];
        print('User Profile:');
        print('- Name: ${profile['firstName']} ${profile['lastName']}');
        print('- Email: ${profile['email']}');
        print('- Phone: ${profile['phoneNumber']}');
      } else {
        print('Failed to get profile: ${response['message']}');
      }
    } catch (e) {
      print('Error getting user profile: $e');
    }
  }

  /// Example: Update user profile
  static Future<void> updateProfileExample() async {
    try {
      final profileData = {
        'firstName': 'John',
        'lastName': 'Doe',
        'phoneNumber': '+1234567890',
      };
      
      final response = await apiService.updateCurrentUserProfile(profileData);
      
      if (response['success']) {
        print('Profile updated successfully!');
      } else {
        print('Failed to update profile: ${response['message']}');
      }
    } catch (e) {
      print('Error updating profile: $e');
    }
  }

  // ===== PRODUCTS EXAMPLES =====

  /// Example: Get all products
  static Future<void> getAllProductsExample() async {
    try {
      final response = await apiService.products.getAllProducts(
        page: 1,
        limit: 20,
        categoryId: 'fruits',
        minPrice: 1.0,
        maxPrice: 50.0,
      );
      
      if (response['success']) {
        final products = response['data']['products'] ?? [];
        print('Found ${products.length} products');
        
        for (final product in products) {
          print('- ${product['name']}: \$${product['price']}');
        }
      } else {
        print('Failed to get products: ${response['message']}');
      }
    } catch (e) {
      print('Error getting products: $e');
    }
  }

  /// Example: Search products
  static Future<void> searchProductsExample() async {
    try {
      final response = await apiService.products.searchProducts(
        query: 'apple',
        limit: 10,
      );
      
      if (response['success']) {
        final products = response['data']['products'] ?? [];
        print('Found ${products.length} products matching "apple"');
      } else {
        print('Failed to search products: ${response['message']}');
      }
    } catch (e) {
      print('Error searching products: $e');
    }
  }

  /// Example: Get product by ID
  static Future<void> getProductByIdExample() async {
    try {
      final response = await apiService.products.getProductById('product_id_here');
      
      if (response['success']) {
        final product = response['data'];
        print('Product Details:');
        print('- Name: ${product['name']}');
        print('- Price: \$${product['price']}');
        print('- Description: ${product['description']}');
        print('- Category: ${product['category']}');
      } else {
        print('Failed to get product: ${response['message']}');
      }
    } catch (e) {
      print('Error getting product: $e');
    }
  }

  // ===== CART EXAMPLES =====

  /// Example: Get user cart
  static Future<void> getCartExample() async {
    try {
      final response = await apiService.getCurrentUserCart();
      
      if (response['success']) {
        final cart = response['data'];
        final items = cart['items'] ?? [];
        final total = cart['total'] ?? 0.0;
        
        print('Cart Items: ${items.length}');
        print('Total: \$${total}');
        
        for (final item in items) {
          print('- ${item['productName']}: ${item['quantity']} x \$${item['price']}');
        }
      } else {
        print('Failed to get cart: ${response['message']}');
      }
    } catch (e) {
      print('Error getting cart: $e');
    }
  }

  /// Example: Add product to cart
  static Future<void> addToCartExample() async {
    try {
      final response = await apiService.addToCurrentUserCart('product_id_here', 2);
      
      if (response['success']) {
        print('Product added to cart successfully!');
      } else {
        print('Failed to add to cart: ${response['message']}');
      }
    } catch (e) {
      print('Error adding to cart: $e');
    }
  }

  /// Example: Update cart item quantity
  static Future<void> updateCartQuantityExample() async {
    try {
      final response = await apiService.cart.updateCartItemQuantity(
        apiService.userId!,
        'product_id_here',
        3,
        authToken: apiService.authToken,
      );
      
      if (response['success']) {
        print('Cart quantity updated successfully!');
      } else {
        print('Failed to update cart quantity: ${response['message']}');
      }
    } catch (e) {
      print('Error updating cart quantity: $e');
    }
  }

  // ===== ORDERS EXAMPLES =====

  /// Example: Get user orders
  static Future<void> getOrdersExample() async {
    try {
      final response = await apiService.getCurrentUserOrders(page: 1, limit: 10);
      
      if (response['success']) {
        final orders = response['data']['orders'] ?? [];
        print('Found ${orders.length} orders');
        
        for (final order in orders) {
          print('- Order ${order['orderId']}: ${order['status']} - \$${order['total']}');
        }
      } else {
        print('Failed to get orders: ${response['message']}');
      }
    } catch (e) {
      print('Error getting orders: $e');
    }
  }

  /// Example: Create order
  static Future<void> createOrderExample() async {
    try {
      final shippingAddress = apiService.orders.createShippingAddress(
        name: 'John Doe',
        street: '123 Main St',
        city: 'New York',
        state: 'NY',
        postalCode: '10001',
        country: 'USA',
        phoneNumber: '+1234567890',
      );
      
      final orderData = apiService.orders.createOrderData(
        shippingAddress: shippingAddress,
        paymentMethod: 'credit_card',
        specialInstructions: 'Please deliver in the morning',
      );
      
      final response = await apiService.orders.createOrder(
        uid: apiService.userId!,
        orderData: orderData,
        authToken: apiService.authToken,
      );
      
      if (response['success']) {
        print('Order created successfully!');
        print('Order ID: ${response['data']['orderId']}');
      } else {
        print('Failed to create order: ${response['message']}');
      }
    } catch (e) {
      print('Error creating order: $e');
    }
  }

  // ===== ADDRESS EXAMPLES =====

  /// Example: Get user addresses
  static Future<void> getAddressesExample() async {
    try {
      final response = await apiService.getCurrentUserAddresses();
      
      if (response['success']) {
        final addresses = response['data']['addresses'] ?? [];
        print('Found ${addresses.length} addresses');
        
        for (final address in addresses) {
          print('- ${address['name']}: ${address['street']}, ${address['city']}');
        }
      } else {
        print('Failed to get addresses: ${response['message']}');
      }
    } catch (e) {
      print('Error getting addresses: $e');
    }
  }

  /// Example: Add new address
  static Future<void> addAddressExample() async {
    try {
      final addressData = apiService.address.createAddressData(
        name: 'John Doe',
        phoneNumber: '+1234567890',
        street: '456 Oak Ave',
        city: 'Los Angeles',
        state: 'CA',
        postalCode: '90210',
        country: 'USA',
      );
      
      final response = await apiService.addAddressToCurrentUser(addressData);
      
      if (response['success']) {
        print('Address added successfully!');
        print('Address ID: ${response['data']['addressId']}');
      } else {
        print('Failed to add address: ${response['message']}');
      }
    } catch (e) {
      print('Error adding address: $e');
    }
  }

  // ===== CATEGORIES EXAMPLES =====

  /// Example: Get all categories
  static Future<void> getCategoriesExample() async {
    try {
      final response = await apiService.categories.getAllCategories();
      
      if (response['success']) {
        final categories = response['data']['categories'] ?? [];
        print('Found ${categories.length} categories');
        
        for (final category in categories) {
          print('- ${category['name']}: ${category['description']}');
        }
      } else {
        print('Failed to get categories: ${response['message']}');
      }
    } catch (e) {
      print('Error getting categories: $e');
    }
  }

  // ===== SMS AUTHENTICATION EXAMPLES =====

  /// Example: Send OTP
  static Future<void> sendOtpExample() async {
    try {
      final phoneNumber = apiService.sms.formatPhoneNumber('1234567890');
      
      if (!apiService.sms.isValidPhoneNumber(phoneNumber)) {
        print('Invalid phone number format');
        return;
      }
      
      final response = await apiService.sms.sendOtp(phoneNumber);
      
      if (response['success']) {
        print('OTP sent successfully!');
      } else {
        print('Failed to send OTP: ${response['message']}');
      }
    } catch (e) {
      print('Error sending OTP: $e');
    }
  }

  /// Example: Verify OTP
  static Future<void> verifyOtpExample() async {
    try {
      final phoneNumber = apiService.sms.formatPhoneNumber('1234567890');
      final otp = '123456';
      
      if (!apiService.sms.isValidOtp(otp)) {
        print('Invalid OTP format');
        return;
      }
      
      final response = await apiService.sms.verifyOtp(phoneNumber, otp);
      
      if (response['success']) {
        print('OTP verified successfully!');
      } else {
        print('Failed to verify OTP: ${response['message']}');
      }
    } catch (e) {
      print('Error verifying OTP: $e');
    }
  }

  // ===== COMPLETE WORKFLOW EXAMPLE =====

  /// Example: Complete shopping workflow
  static Future<void> completeShoppingWorkflow() async {
    try {
      print('=== Starting Shopping Workflow ===');
      
      // 1. Login user
      final loginResponse = await apiService.loginUser('user@example.com', 'password123');
      if (!loginResponse['success']) {
        print('Login failed: ${loginResponse['message']}');
        return;
      }
      print('✓ User logged in successfully');
      
      // 2. Get products
      final productsResponse = await apiService.products.getAllProducts(limit: 5);
      if (!productsResponse['success']) {
        print('Failed to get products: ${productsResponse['message']}');
        return;
      }
      print('✓ Products loaded successfully');
      
      // 3. Add product to cart
      final products = productsResponse['data']['products'] ?? [];
      if (products.isNotEmpty) {
        final productId = products[0]['id'];
        final addToCartResponse = await apiService.addToCurrentUserCart(productId, 2);
        if (addToCartResponse['success']) {
          print('✓ Product added to cart');
        } else {
          print('Failed to add to cart: ${addToCartResponse['message']}');
        }
      }
      
      // 4. Get cart
      final cartResponse = await apiService.getCurrentUserCart();
      if (cartResponse['success']) {
        print('✓ Cart retrieved successfully');
      } else {
        print('Failed to get cart: ${cartResponse['message']}');
      }
      
      // 5. Get addresses
      final addressesResponse = await apiService.getCurrentUserAddresses();
      if (addressesResponse['success']) {
        print('✓ Addresses loaded successfully');
      } else {
        print('Failed to get addresses: ${addressesResponse['message']}');
      }
      
      print('=== Shopping Workflow Completed ===');
      
    } catch (e) {
      print('Error in shopping workflow: $e');
    }
  }
}
