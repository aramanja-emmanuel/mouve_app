import 'package:flutter/material.dart';
import 'package:mouve_app/delivery_screen.dart';
import 'package:mouve_app/dispatch_info_screen.dart';
import 'package:mouve_app/home_screen.dart';


// import 'user_home_screen.dart';  // Add your screens
// import 'agent_home_screen.dart'; // Add your screens

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mouve Logistics',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      // Define initial route
      initialRoute: '/',
      // Define all routes
      routes: {
         '/': (context) => const DispatchInfoScreen(),
        // '/': (context) => const DeliveryScreen(),
      // routes: {
      //   '/': (context) => const HomeScreen(),
      //   '/': (context) => const SplashScreen(),
      //   '/onboarding': (context) => const OnboardingScreen(),
      //   '/user-selection': (context) => const UserSelectionScreen(),
      //  '/user-phone sign up': (context) => const PhoneSignUpPage(),
      //    '/user-verify number screen': (context) => const VerifyNumberScreen(),
      //    '/user-Sign Up': (context) =>  SignUpScreen(), 
      //     '/user-Login screen': (context) => const LoginScreen (),
      //   '/user-Forgot password screen': (context) => const ForgotPasswordScreen(),
      //    '/': (context) => const SplashScreen(),
      //   '/onboarding': (context) => const OnboardingScreen(),
      //   '/user-selection': (context) => const UserSelectionScreen(),
      //  '/user-phone sign up': (context) => const PhoneSignUpPage(),
      //    '/user-verify number screen': (context) => const VerifyNumberScreen(),
      //    '/user-Sign Up': (context) =>  SignUpScreen(), 
      //     '/user-Login screen': (context) => const LoginScreen (),
      //   '/user-Forgot password screen': (context) => const ForgotPasswordScreen(),
      },
    );
  }
}

