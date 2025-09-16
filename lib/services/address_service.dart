import 'package:tazaj/services/api_base_service.dart';

class AddressService {
  /// Get user addresses
  static Future<Map<String, dynamic>> getUserAddresses(String uid, {String? authToken}) async {
    return await ApiBaseService.post(
      'address-getUserAddresses',
      {
        'uid': uid,
      },
      authToken: authToken,
    );
  }

  /// Add new address
  static Future<Map<String, dynamic>> addAddress(
    String uid, 
    Map<String, dynamic> addressData, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'address-addAddress',
      {
        'uid': uid,
        'addressData': addressData,
      },
      authToken: authToken,
    );
  }

  /// Update existing address
  static Future<Map<String, dynamic>> updateAddress(
    String uid, 
    String addressId, 
    Map<String, dynamic> addressData, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'address-updateAddress',
      {
        'uid': uid,
        'addressId': addressId,
        'addressData': addressData,
      },
      authToken: authToken,
    );
  }

  /// Delete address
  static Future<Map<String, dynamic>> deleteAddress(
    String uid, 
    String addressId, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'address-deleteAddress',
      {
        'uid': uid,
        'addressId': addressId,
      },
      authToken: authToken,
    );
  }

  /// Set default address
  static Future<Map<String, dynamic>> setDefaultAddress(
    String uid, 
    String addressId, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'address-setDefaultAddress',
      {
        'uid': uid,
        'addressId': addressId,
      },
      authToken: authToken,
    );
  }

  /// Helper method to create address data
  static Map<String, dynamic> createAddressData({
    required String name,
    required String phoneNumber,
    required String street,
    required String city,
    required String state,
    required String postalCode,
    required String country,
  }) {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'street': street,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
    };
  }
}
