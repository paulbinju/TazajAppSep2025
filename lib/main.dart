import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tazaj/cubits/home_provider.dart';
import 'package:tazaj/screens/splash_screen.dart';
import 'package:tazaj/screens/onboarding_screen.dart';
import 'package:tazaj/screens/login_screen.dart';
import 'package:tazaj/screens/register_screen.dart';
import 'package:tazaj/screens/main_navigation.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
          create: (_) => CounterProvider(),

    child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tazaj',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/main': (context) => MainNavigation(),
      },
    );
  }
}
