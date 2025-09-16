import 'package:tazaj/services/api_base_service.dart';

class CategoriesService {
  /// Get all categories
  static Future<Map<String, dynamic>> getAllCategories() async {
    return await ApiBaseService.get('categories-getAllCategories');
  }

  /// Get category by ID
  static Future<Map<String, dynamic>> getCategoryById(String categoryId) async {
    return await ApiBaseService.get(
      'categories-getCategoryById',
      queryParams: {'id': categoryId},
    );
  }

  /// Search categories
  static Future<Map<String, dynamic>> searchCategories(String query) async {
    return await ApiBaseService.get(
      'categories-searchCategories',
      queryParams: {'query': query},
    );
  }

  /// Create new category (requires admin privileges)
  static Future<Map<String, dynamic>> createCategory({
    required String name,
    required String description,
    String? imageUrl,
    String? authToken,
  }) async {
    final data = <String, dynamic>{
      'name': name,
      'description': description,
    };

    if (imageUrl != null) data['imageUrl'] = imageUrl;

    return await ApiBaseService.post(
      'categories-createCategory',
      data,
      authToken: authToken,
    );
  }

  /// Update category (requires admin privileges)
  static Future<Map<String, dynamic>> updateCategory({
    required String categoryId,
    String? name,
    String? description,
    String? imageUrl,
    String? authToken,
  }) async {
    final data = <String, dynamic>{};
    
    if (name != null) data['name'] = name;
    if (description != null) data['description'] = description;
    if (imageUrl != null) data['imageUrl'] = imageUrl;

    return await ApiBaseService.put(
      'categories-updateCategory',
      data,
      queryParams: {'id': categoryId},
      authToken: authToken,
    );
  }

  /// Delete category (requires admin privileges)
  static Future<Map<String, dynamic>> deleteCategory({
    required String categoryId,
    String? authToken,
  }) async {
    return await ApiBaseService.delete(
      'categories-deleteCategory',
      queryParams: {'id': categoryId},
      authToken: authToken,
    );
  }
}
