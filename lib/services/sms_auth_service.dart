import 'package:tazaj/services/api_base_service.dart';

class SmsAuthService {
  /// Send OTP to phone number
  static Future<Map<String, dynamic>> sendOtp(String phoneNumber) async {
    return await ApiBaseService.post(
      'infoBip-sendOtpHandler',
      {
        'phoneNumber': phoneNumber,
      },
    );
  }

  /// Verify OTP
  static Future<Map<String, dynamic>> verifyOtp(String phoneNumber, String otp) async {
    return await ApiBaseService.post(
      'infoBip-verifyOtpHandler',
      {
        'phoneNumber': phoneNumber,
        'otp': otp,
      },
    );
  }

  /// Helper method to format phone number
  static String formatPhoneNumber(String phoneNumber) {
    // Remove all non-digit characters
    String cleaned = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    
    // Add + if not present
    if (!cleaned.startsWith('+')) {
      cleaned = '+$cleaned';
    }
    
    return cleaned;
  }

  /// Helper method to validate phone number format
  static bool isValidPhoneNumber(String phoneNumber) {
    // Basic validation for international phone numbers
    final phoneRegex = RegExp(r'^\+[1-9]\d{1,14}$');
    return phoneRegex.hasMatch(formatPhoneNumber(phoneNumber));
  }

  /// Helper method to validate OTP format
  static bool isValidOtp(String otp) {
    // OTP should be 4-6 digits
    final otpRegex = RegExp(r'^\d{4,6}$');
    return otpRegex.hasMatch(otp);
  }
}
