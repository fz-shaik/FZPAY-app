import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';
import 'bank_selection_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isRegistering = false;

  // Email validation regex
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Phone number validation regex (10 digits)
  bool _isValidPhone(String phone) {
    return RegExp(r'^[0-9]{10}$').hasMatch(phone);
  }

  // Password validation (at least 6 characters with at least one special symbol)
  bool _isValidPassword(String password) {
    if (password.length < 6) return false;
    return RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FZ PAY'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Updated Logo - FZ text properly positioned
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Clean "FZ" logo without diamond shape
                  Container(
                    width: 80,
                    height: 80,
                    child: CustomPaint(
                      size: const Size(80, 80),
                      painter: FZLogoPainter(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // "PAY" text
                  const Text(
                    'PAY',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // One-line description
              const Text(
                'Secure and fast payment solution',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              if (_isRegistering) ...[
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    hintText: 'Full Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your full name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
              ],
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  hintText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!_isValidEmail(value)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  hintText: 'Password (min 6 chars, 1 special symbol)',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }
                  if (!_isValidPassword(value)) {
                    return 'Password must contain at least one special symbol';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : (_isRegistering ? _handleRegister : _handleLogin),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(
                          _isRegistering ? 'Register' : 'Login',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  setState(() {
                    _isRegistering = !_isRegistering;
                  });
                },
                child: Text(
                  _isRegistering 
                      ? 'Already have an account? Login' 
                      : 'Don\'t have an account? Register',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    try {
      // Sign in with Firebase Authentication
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        // Store login details in Firebase
        bool stored = await FirebaseService().storeLoginDetails(
          email: email,
          name: credential.user!.displayName ?? 'User',
          timestamp: DateTime.now().toIso8601String(),
        );
        
        if (!stored) {
          print('Failed to store login details in Firebase');
          _showError('Failed to connect to database. Please check your internet connection and try again.');
          setState(() {
            _isLoading = false;
          });
          return;
        }
        
        // Navigate to bank selection screen instead of home screen
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => BankSelectionScreen(
              userName: credential.user!.displayName ?? 'User',
              userPhone: '+91 9876543210', // Default phone number
            ),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      String message = 'Authentication failed. ';
      if (e.code == 'user-not-found') {
        message += 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message += 'Wrong password provided for that user.';
      } else {
        message += e.message ?? 'Unknown error occurred.';
      }
      _showError(message);
    } catch (e) {
      print('Login error: $e');
      _showError('An unexpected error occurred. Please try again.');
    }

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    try {
      // Create user with Firebase Authentication
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (credential.user != null) {
        // Update user profile with display name
        await credential.user!.updateDisplayName(name);
        
        // Store registration details in Firebase
        bool stored = await FirebaseService().storeLoginDetails(
          email: email,
          name: name,
          timestamp: DateTime.now().toIso8601String(),
        );
        
        if (!stored) {
          print('Failed to store registration details in Firebase');
          _showError('Failed to connect to database. Please check your internet connection and try again.');
          setState(() {
            _isLoading = false;
          });
          return;
        }

        // Show success message and switch to login mode
        _showSuccess('Registration successful! You can now login.');
        setState(() {
          _isLoading = false;
          _isRegistering = false;
        });
      }
    } on FirebaseAuthException catch (e) {
      String message = 'Registration failed. ';
      if (e.code == 'email-already-in-use') {
        message += 'The email address is already registered.';
      } else if (e.code == 'invalid-email') {
        message += 'The email address is invalid.';
      } else if (e.code == 'operation-not-allowed') {
        message += 'Email/password accounts are not enabled.';
      } else if (e.code == 'weak-password') {
        message += 'The password is too weak.';
      } else {
        message += e.message ?? 'Unknown error occurred.';
      }
      _showError(message);
    } catch (e) {
      print('Registration error: $e');
      _showError('An unexpected error occurred. Please try again.');
    }

    setState(() {
      _isLoading = false;
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }
}

class FZLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF1E3A8A)
      ..style = PaintingStyle.fill;

    // Create bold "FZ" letters that are centered and more readable
    final path = Path();
    
    // Draw bold "F"
    path.moveTo(size.width * 0.2, size.height * 0.2);
    path.lineTo(size.width * 0.5, size.height * 0.2);
    path.lineTo(size.width * 0.5, size.height * 0.3);
    path.lineTo(size.width * 0.3, size.height * 0.3);
    path.lineTo(size.width * 0.3, size.height * 0.4);
    path.lineTo(size.width * 0.5, size.height * 0.4);
    path.lineTo(size.width * 0.5, size.height * 0.5);
    path.lineTo(size.width * 0.3, size.height * 0.5);
    path.lineTo(size.width * 0.3, size.height * 0.75);
    path.lineTo(size.width * 0.2, size.height * 0.75);
    path.close();
    
    // Draw bold "Z"
    path.moveTo(size.width * 0.6, size.height * 0.2);
    path.lineTo(size.width * 0.9, size.height * 0.2);
    path.lineTo(size.width * 0.9, size.height * 0.3);
    path.lineTo(size.width * 0.65, size.height * 0.6);
    path.lineTo(size.width * 0.9, size.height * 0.6);
    path.lineTo(size.width * 0.9, size.height * 0.75);
    path.lineTo(size.width * 0.6, size.height * 0.75);
    path.lineTo(size.width * 0.6, size.height * 0.65);
    path.lineTo(size.width * 0.85, size.height * 0.4);
    path.lineTo(size.width * 0.6, size.height * 0.4);
    path.close();
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
