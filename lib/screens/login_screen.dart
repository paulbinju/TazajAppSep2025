import 'package:flutter/material.dart';
import 'package:tazaj/services/api_service_manager.dart';
import 'package:tazaj/utils/app_colors.dart';
import 'package:tazaj/utils/app_sizes.dart';
import 'package:tazaj/widgets/text.dart';
import 'package:tazaj/widgets/text_field.dart';
import 'package:tazaj/widgets/elevated_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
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
        final response = await apiService.loginUser(
          _emailController.text,
          _passwordController.text,
        );

        // Hide loading indicator
        Navigator.pop(context);

        if (response['success']) {
          // Store user data
          final userData = response['user'];
          
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Login successful!'),
              backgroundColor: Colors.green,
            ),
          );
          
          // Print user information (for debugging)
          if (userData != null) {
            print('Customer logged in: ${userData['profile']?['fullName'] ?? 'Unknown'}');
            print('Points: ${userData['profile']?['points'] ?? 'N/A'}');
            print('Orders: ${userData['orders']?.length ?? 0}');
            print('Addresses: ${userData['addresses']?.length ?? 0}');
          }
          
          // Navigate back to main app
          Navigator.pop(context);
        } else {
          // Show error message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(response['message'] ?? 'Login failed'),
              backgroundColor: Colors.red,
            ),
          );
          print('Login failed: ${response['message']}');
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
          icon: Icon(Icons.close, color: AppColors.primaryColor),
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
                SizedBox(height: AppSizes.getScreenHeight(context) * 0.1),
                
                // Logo and Welcome Text
                Column(
                  children: [
                    Image.asset(
                      'assets/images/talezy_logo.png',
                      height: 80,
                    ),
                    SizedBox(height: 20),
                                         CText(
                       txt: 'Welcome Back!',
                       size: 24,
                       weight: FontWeight.bold,
                       color: AppColors.primaryColor,
                     ),
                    SizedBox(height: 8),
                    CText(
                      txt: 'Sign in to continue shopping',
                      size: 16,
                      color: AppColors.greyText,
                    ),
                  ],
                ),
                
                SizedBox(height: AppSizes.getScreenHeight(context) * 0.08),
                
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
                       return 'Please enter your password';
                     }
                     if (value.length < 6) {
                       return 'Password must be at least 6 characters';
                     }
                     return null;
                   },
                 ),
                
                SizedBox(height: 10),
                
                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: Navigate to forgot password screen
                    },
                    child: CText(
                      txt: 'Forgot Password?',
                      size: 14,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                
                SizedBox(height: 30),
                
                // Login Button
                CElevatedButton(
                  onPressed: _login,
                  text: 'Login',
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
                
                // Social Login Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Implement Google login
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
                          // TODO: Implement Facebook login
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
                
                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CText(
                      txt: "Don't have an account? ",
                      size: 14,
                      color: AppColors.greyText,
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/register');
                      },
                                             child: CText(
                         txt: 'Register',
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
