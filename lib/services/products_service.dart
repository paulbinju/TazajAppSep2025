import 'package:tazaj/services/api_base_service.dart';

class ProductsService {
  /// Get all products with filters
  static Future<Map<String, dynamic>> getAllProducts({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? brandId,
    String? searchQuery,
    double? minPrice,
    double? maxPrice,
    String sortBy = 'createdAt',
    String sortOrder = 'desc',
  }) async {
    final data = <String, dynamic>{
      'page': page,
      'limit': limit,
      'sortBy': sortBy,
      'sortOrder': sortOrder,
    };

    if (categoryId != null) data['categoryId'] = categoryId;
    if (brandId != null) data['brandId'] = brandId;
    if (searchQuery != null) data['searchQuery'] = searchQuery;
    if (minPrice != null) data['minPrice'] = minPrice;
    if (maxPrice != null) data['maxPrice'] = maxPrice;

    return await ApiBaseService.post('products-getAllProducts', data);
  }

  /// Get product by ID
  static Future<Map<String, dynamic>> getProductById(String productId) async {
    return await ApiBaseService.post(
      'products-getProductById',
      {
        'productId': productId,
      },
    );
  }

  /// Search products
  static Future<Map<String, dynamic>> searchProducts({
    required String query,
    int limit = 10,
    String? categoryId,
  }) async {
    final data = <String, dynamic>{
      'query': query,
      'limit': limit,
    };

    if (categoryId != null) data['categoryId'] = categoryId;

    return await ApiBaseService.post('products-searchProducts', data);
  }

  /// Get featured products
  static Future<Map<String, dynamic>> getFeaturedProducts({int limit = 10}) async {
    return await ApiBaseService.post(
      'products-getFeaturedProducts',
      {
        'limit': limit,
      },
    );
  }

  /// Get products by category
  static Future<Map<String, dynamic>> getProductsByCategory({
    required String categoryId,
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiBaseService.post(
      'products-getProductsByCategory',
      {
        'categoryId': categoryId,
        'page': page,
        'limit': limit,
      },
    );
  }

  /// Get products by brand
  static Future<Map<String, dynamic>> getProductsByBrand({
    required String brandId,
    int page = 1,
    int limit = 20,
  }) async {
    return await ApiBaseService.post(
      'products-getProductsByBrand',
      {
        'brandId': brandId,
        'page': page,
        'limit': limit,
      },
    );
  }
}
