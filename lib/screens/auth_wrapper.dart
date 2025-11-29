import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'bank_selection_screen.dart';
import 'login_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Show splash screen while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Color(0xFF1E3A8A),
              ),
            ),
          );
        }
        
        // Show bank selection screen if user is logged in, otherwise show login screen
        if (snapshot.hasData) {
          final user = snapshot.data;
          return BankSelectionScreen(
            userName: user?.displayName ?? 'User',
            userPhone: '+91 9876543210', // Default phone number
          );
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}