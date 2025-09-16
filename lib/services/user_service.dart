import 'package:tazaj/services/api_base_service.dart';

class UserService {
  /// Get user profile by UID
  static Future<Map<String, dynamic>> getUserProfile(String uid, {String? authToken}) async {
    return await ApiBaseService.post(
      'user-getUserProfile',
      {
        'uid': uid,
      },
      authToken: authToken,
    );
  }

  /// Update user profile
  static Future<Map<String, dynamic>> updateUserProfile(
    String uid, 
    Map<String, dynamic> profileData, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'user-updateUserProfile',
      {
        'uid': uid,
        'profileData': profileData,
      },
      authToken: authToken,
    );
  }

  /// Delete user account
  static Future<Map<String, dynamic>> deleteUserAccount(
    String uid, 
    String password, 
    {String? authToken}
  ) async {
    return await ApiBaseService.post(
      'user-deleteUserAccount',
      {
        'uid': uid,
        'password': password,
      },
      authToken: authToken,
    );
  }

  /// Get user statistics
  static Future<Map<String, dynamic>> getUserStats(String uid, {String? authToken}) async {
    return await ApiBaseService.post(
      'user-getUserStats',
      {
        'uid': uid,
      },
      authToken: authToken,
    );
  }

  /// Helper method to update specific profile fields
  static Future<Map<String, dynamic>> updateProfileFields(
    String uid,
    {
      String? firstName,
      String? lastName,
      String? phoneNumber,
      String? profilePicture,
      String? authToken,
    }
  ) async {
    final profileData = <String, dynamic>{};
    
    if (firstName != null) profileData['firstName'] = firstName;
    if (lastName != null) profileData['lastName'] = lastName;
    if (phoneNumber != null) profileData['phoneNumber'] = phoneNumber;
    if (profilePicture != null) profileData['profilePicture'] = profilePicture;

    return await updateUserProfile(uid, profileData, authToken: authToken);
  }
}
