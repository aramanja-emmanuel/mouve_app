import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

// import your PhoneSignUpPage
import 'phone_sign_up_page.dart'; 

class UserSelectionScreen extends StatelessWidget {
  const UserSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red, width: 3), // debug border
        ),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Title
            const Text(
              'Which one\nare you?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w300,
              ),
            ),

            const SizedBox(height: 40),

            // SVG illustration
            SvgPicture.asset(
              'assets/images/mouve12.svg',
              height: 150,
              fit: BoxFit.contain,
              placeholderBuilder: (context) => Icon(
                Icons.people_alt,
                size: 80,
                color: Colors.orange.shade700,
              ),
            ),

            const SizedBox(height: 60),

            // User button
            _buildButton(
              context: context,
              label: 'User',
              color: Colors.white,
              textColor: Colors.red,
            ),

            const SizedBox(height: 16),

            // Agent button
            _buildButton(
              context: context,
              label: 'Agent',
              color: Colors.red,
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable button builder
  Widget _buildButton({
    required BuildContext context,
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return SizedBox(
      width: 200,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to PhoneSignUpPage
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PhoneSignUpPage(),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: label == "User"
                ? const BorderSide(color: Colors.red, width: 2)
                : BorderSide.none,
          ),
          elevation: 0,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
