import 'package:flutter/material.dart';
import 'login_screen.dart'; // <-- import your login screen

class SignUpScreen extends StatefulWidget {
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),

              // Header text
              Text(
                'Enter your phone number to sign up',
                style: TextStyle(color: Colors.grey[400], fontSize: 13),
              ),

              SizedBox(height: 8),

              // Title
              Text(
                'Create an',
                style: TextStyle(fontSize: 32, fontStyle: FontStyle.italic),
              ),
              Text(
                'account',
                style: TextStyle(fontSize: 32, fontStyle: FontStyle.italic),
              ),

              SizedBox(height: 30),

              // Firstname
              buildLabel('Firstname'),
              buildTextField(),

              SizedBox(height: 20),

              // Lastname
              buildLabel('Lastname'),
              buildTextField(),

              SizedBox(height: 20),

              // Email
              buildLabel('Email'),
              buildTextField(),

              SizedBox(height: 20),

              // Password
              buildLabel('Password'),
              buildPasswordField(),

              SizedBox(height: 30),

              // Sign Up Button
              buildSignUpButton(),

              SizedBox(height: 16),

              // Already have account
              buildFooterText(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: TextStyle(color: Colors.grey[400], fontSize: 13),
      ),
    );
  }

  Widget buildTextField() {
    return TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        contentPadding: EdgeInsets.all(16),
      ),
    );
  }

  Widget buildPasswordField() {
    return TextField(
      obscureText: hidePassword,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        contentPadding: EdgeInsets.all(16),
        suffixIcon: IconButton(
          icon: Icon(
            hidePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: Colors.grey[400],
          ),
          onPressed: () {
            setState(() {
              hidePassword = !hidePassword;
            });
          },
        ),
      ),
    );
  }

  Widget buildSignUpButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // Handle signup logic
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF8B1538),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          'Sign Up',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }

  Widget buildFooterText(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Already have an account?  ',
            style: TextStyle(fontSize: 14),
          ),
          GestureDetector(
            onTap: () {
              // Navigate to login screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            child: Text(
              'Login',
              style: TextStyle(color: Colors.red, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
