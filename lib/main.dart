import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/bank_selection_screen.dart';
import 'screens/firebase_test_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/notifications_screen.dart';
// Removed about screen import

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FZ PAY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E3A8A)),
        useMaterial3: true,
      ),
      home: const SplashScreen(), // Start with splash screen
      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(userName: 'User', userPhone: '+91 9876543210'),
        '/bank-selection': (context) => const BankSelectionScreen(userName: 'User', userPhone: '+91 9876543210'),
        '/firebase-test': (context) => const FirebaseTestScreen(),
        '/user-profile': (context) => const UserProfileScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        // Removed about screen route
      },
    );
  }
}