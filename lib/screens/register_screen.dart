import 'package:flutter/material.dart';
import 'package:tazaj/services/api_service_manager.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/text.dart';
import 'package:tazaj/widgets/text_field.dart';
import 'package:tazaj/widgets/elevated_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      try {
        // Show loading indicator
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
              ),
            );
          },
        );

        // Use the API Service Manager
        final response = await apiService.registerUser(
          _emailController.text,
          _passwordController.text,
        );

        // Hide loading indicator
        Navigator.pop(context);

        if (response['success']) {
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Registration successful! Please login.'),
              backgroundColor: Colors.green,
            ),
          );
          
          // Navigate back to login screen
          Navigator.pop(context);
        } else {
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(response['message'] ?? 'Registration failed'),
              backgroundColor: Colors.red,
            ),
          );
          print('Registration failed: ${response['message']}');
        }
      } catch (e) {
        // Hide loading indicator
        Navigator.pop(context);
        
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Network error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
        print('Error: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSizes.screenHorizontalPadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: AppSizes.getScreenHeight(context) * 0.05),
                
                // Logo and Welcome Text
                Column(
                  children: [
                    Image.asset(
                      'assets/images/talezy_logo.png',
                      height: 70,
                    ),
                    SizedBox(height: 20),
                                         CText(
                       txt: 'Create Account',
                       size: 24,
                       weight: FontWeight.bold,
                       color: AppColors.primaryColor,
                     ),
                    SizedBox(height: 8),
                                         CText(
                       txt: 'Join us and start shopping fresh products',
                       size: 16,
                       color: AppColors.greyText,
                       align: TextAlign.center,
                     ),
                  ],
                ),
                
                SizedBox(height: AppSizes.getScreenHeight(context) * 0.06),
                
                                 // Full Name Field
                 CTextField(
                   textEditingController: _nameController,
                   hintText: 'Full Name',
                   prefixIcon: Icons.person_outlined,
                   keyboardType: TextInputType.name,
                   validator: (value) {
                     if (value == null || value.isEmpty) {
                       return 'Please enter your full name';
                     }
                     if (value.length < 2) {
                       return 'Name must be at least 2 characters';
                     }
                     return null;
                   },
                 ),
                
                SizedBox(height: 20),
                
                                 // Email Field
                 CTextField(
                   textEditingController: _emailController,
                   hintText: 'Email',
                   prefixIcon: Icons.email_outlined,
                   keyboardType: TextInputType.emailAddress,
                   validator: (value) {
                     if (value == null || value.isEmpty) {
                       return 'Please enter your email';
                     }
                     if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                       return 'Please enter a valid email';
                     }
                     return null;
                   },
                 ),
                
                SizedBox(height: 20),
                
                                 // Password Field
                 CTextField(
                   textEditingController: _passwordController,
                   hintText: 'Password',
                   prefixIcon: Icons.lock_outlined,
                   obscureText: !_isPasswordVisible,
                   suffixIcon: IconButton(
                     icon: Icon(
                       _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                       color: AppColors.greyText,
                     ),
                     onPressed: () {
                       setState(() {
                         _isPasswordVisible = !_isPasswordVisible;
                       });
                     },
                   ),
                   validator: (value) {
                     if (value == null || value.isEmpty) {
                       return 'Please enter a password';
                     }
                     if (value.length < 6) {
                       return 'Password must be at least 6 characters';
                     }
                     return null;
                   },
                 ),
                
                SizedBox(height: 20),
                
                                 // Confirm Password Field
                 CTextField(
                   textEditingController: _confirmPasswordController,
                   hintText: 'Confirm Password',
                   prefixIcon: Icons.lock_outlined,
                   obscureText: !_isConfirmPasswordVisible,
                   suffixIcon: IconButton(
                     icon: Icon(
                       _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                       color: AppColors.greyText,
                     ),
                     onPressed: () {
                       setState(() {
                         _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                       });
                     },
                   ),
                   validator: (value) {
                     if (value == null || value.isEmpty) {
                       return 'Please confirm your password';
                     }
                     if (value != _passwordController.text) {
                       return 'Passwords do not match';
                     }
                     return null;
                   },
                 ),
                
                SizedBox(height: 30),
                
                // Terms and Conditions
                Row(
                  children: [
                    Checkbox(
                      value: true, // TODO: Add state management for this
                      onChanged: (value) {
                        // TODO: Handle terms acceptance
                      },
                      activeColor: AppColors.primaryColor,
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.greyText,
                          ),
                          children: [
                            TextSpan(text: 'I agree to the '),
                            TextSpan(
                              text: 'Terms & Conditions',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 30),
                
                // Register Button
                CElevatedButton(
                  onPressed: _register,
                  text: 'Create Account',
                ),
                
                SizedBox(height: 20),
                
                // Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: AppColors.greyText.withOpacity(0.3))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: CText(
                        txt: 'OR',
                        size: 14,
                        color: AppColors.greyText,
                      ),
                    ),
                    Expanded(child: Divider(color: AppColors.greyText.withOpacity(0.3))),
                  ],
                ),
                
                SizedBox(height: 20),
                
                // Social Register Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Implement Google registration
                        },
                        icon: Icon(Icons.g_mobiledata, color: Colors.red),
                        label: CText(txt: 'Google', size: 14),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: AppColors.greyText.withOpacity(0.3)),
                        ),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Implement Facebook registration
                        },
                        icon: Icon(Icons.facebook, color: Colors.blue),
                        label: CText(txt: 'Facebook', size: 14),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: AppColors.greyText.withOpacity(0.3)),
                        ),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 30),
                
                // Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CText(
                      txt: 'Already have an account? ',
                      size: 14,
                      color: AppColors.greyText,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                                             child: CText(
                         txt: 'Login',
                         size: 14,
                         color: AppColors.primaryColor,
                         weight: FontWeight.bold,
                       ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
