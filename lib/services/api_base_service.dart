import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiBaseService {
  static const String _baseUrl = 'https://us-central1-tazaj-f2cf6.cloudfunctions.net';
  
  // Common headers
  static Map<String, String> get _defaultHeaders => {
    'Content-Type': 'application/json',
  };

  // Add auth token to headers if available
  static Map<String, String> _getHeadersWithAuth(String? authToken) {
    final headers = Map<String, String>.from(_defaultHeaders);
    if (authToken != null && authToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer $authToken';
    }
    return headers;
  }

  // Generic POST request
  static Future<Map<String, dynamic>> post(
    String endpoint, 
    Map<String, dynamic> data, 
    {String? authToken}
  ) async {
    try {
      final url = '$_baseUrl/$endpoint';
      final headers = _getHeadersWithAuth(authToken);
      final body = jsonEncode({'data': data});
      
      // Debug logging
      print('🌐 API Request Debug:');
      print('URL: $url');
      print('Headers: $headers');
      print('Body: $body');
      print('Endpoint: $endpoint');
      
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: body,
      );

      // Debug logging
      print('📡 API Response Debug:');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      
      return _handleResponse(response);
    } catch (e) {
      print('❌ API Error: $e');
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }

  // Generic GET request
  static Future<Map<String, dynamic>> get(
    String endpoint, 
    {Map<String, String>? queryParams, String? authToken}
  ) async {
    try {
      Uri uri = Uri.parse('$_baseUrl/$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final response = await http.get(
        uri,
        headers: _getHeadersWithAuth(authToken),
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }

  // Generic PUT request
  static Future<Map<String, dynamic>> put(
    String endpoint, 
    Map<String, dynamic> data, 
    {Map<String, String>? queryParams, String? authToken}
  ) async {
    try {
      Uri uri = Uri.parse('$_baseUrl/$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final response = await http.put(
        uri,
        headers: _getHeadersWithAuth(authToken),
        body: jsonEncode(data),
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }

  // Generic DELETE request
  static Future<Map<String, dynamic>> delete(
    String endpoint, 
    {Map<String, String>? queryParams, String? authToken}
  ) async {
    try {
      Uri uri = Uri.parse('$_baseUrl/$endpoint');
      if (queryParams != null) {
        uri = uri.replace(queryParameters: queryParams);
      }

      final response = await http.delete(
        uri,
        headers: _getHeadersWithAuth(authToken),
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: ${e.toString()}',
        'error': e.toString(),
      };
    }
  }

  // Handle response parsing
  static Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final responseData = jsonDecode(response.body);
      
      if (response.statusCode >= 200 && response.statusCode < 300) {
        return {
          'success': true,
          'data': responseData,
          'statusCode': response.statusCode,
        };
      } else {
        return {
          'success': false,
          'message': responseData['message'] ?? 'Request failed with status ${response.statusCode}',
          'error': responseData['error'],
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Invalid response format',
        'error': e.toString(),
        'statusCode': response.statusCode,
      };
    }
  }
}
