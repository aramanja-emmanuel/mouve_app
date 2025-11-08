import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  final bool isRedTheme;
  const SplashScreen({super.key, this.isRedTheme = true});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to OnboardingScreen after 3 seconds using named route
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            color: widget.isRedTheme ? const Color(0xFFE30613) : Colors.white,
          ),

          // Top pattern
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              widget.isRedTheme
                  ? "assets/images/mouve1.svg"
                  : "assets/images/mouve4.svg",
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
            ),
          ),

          // Bottom pattern
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              widget.isRedTheme
                  ? "assets/images/mouve3.svg"
                  : "assets/images/mouve5.svg",
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
            ),
          ),

          // Center logo + text
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  widget.isRedTheme
                      ? "assets/images/mouve2.svg"
                      : "assets/images/mouve6.svg",
                  height: 80,
                ),
                const SizedBox(height: 12),
                Text(
                  "Mouve",
                  style: TextStyle(
                    color: widget.isRedTheme
                        ? Colors.white
                        : const Color(0xFF8B0D2D),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "LOGISTICS",
                  style: TextStyle(
                    color: widget.isRedTheme
                        ? Colors.white
                        : const Color(0xFF8B0D2D),
                    fontSize: 14,
                    letterSpacing: 2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}