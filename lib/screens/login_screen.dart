import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';
import 'home_screen.dart';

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
  bool _isRegistering = true;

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
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Image Section
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.35,
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCdkKKlcRo_lhMaO5jyP8sx_QQqNnylBiCzmp3YdCjl66WT_OJ1p39xdECs6J4fKvryLbTfLzXpnzdlhYvtp3kmLM_ltmfSx9kSIlGQSFapkllJ73sZQw3jZvH52Ads40ekzQpsp5ekiptnf037FQ3OAvUnhxhkD8pjdmNTQGOvPbz8YOVMXm_VWZAH4zc-GwmsAt8zRT3l7GsHmV-uAqRiHo5cPf8Q4PVMKIqdUcXw3i5fMNna_TGGGLWGQ56cfA7W6pt5JN9FI-k',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFF00009c),
                    child: const Icon(Icons.payment, color: Colors.white, size: 50),
                  );
                },
              ),
            ),
            
            // Main Content Card
            Transform.translate(
              offset: const Offset(0, -32),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 32),
                      // Brand Identity
                      const Text(
                        'FZ PAY',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'MAKE ALL PAYMENTS EFFORTLESSLY',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF94A3B8),
                          fontWeight: FontWeight.w300,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // Full Name (Only for Register)
                      if (_isRegistering) ...[
                        _buildInputLabel('Full Name'),
                        const SizedBox(height: 4),
                        TextFormField(
                          controller: _nameController,
                          style: const TextStyle(fontSize: 14),
                          decoration: _buildInputDecoration('Enter your full name'),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your full name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                      ],

                      // Email Address
                      _buildInputLabel('Email Address'),
                      const SizedBox(height: 4),
                      TextFormField(
                        controller: _emailController,
                        style: const TextStyle(fontSize: 14),
                        keyboardType: TextInputType.emailAddress,
                        decoration: _buildInputDecoration('name@company.com'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.endsWith('@gmail.com')) {
                            return 'Email must end with @gmail.com';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Password
                      _buildInputLabel('Password'),
                      const SizedBox(height: 4),
                      TextFormField(
                        controller: _passwordController,
                        style: const TextStyle(fontSize: 14),
                        obscureText: true,
                        decoration: _buildInputDecoration('••••••••'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
                            return 'Password must contain at least one special character';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 36),

                      // Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isLoading 
                            ? null 
                            : (_isRegistering ? _handleRegister : _handleLogin),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00009c),
                            elevation: 8,
                            shadowColor: const Color(0xFF00009c).withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _isRegistering ? 'Sign Up' : 'Login',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Toggler
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _isRegistering 
                              ? 'Already have an account? ' 
                              : "Don't have an account? ",
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _isRegistering = !_isRegistering;
                              });
                            },
                            child: Text(
                              _isRegistering ? 'Login' : 'Sign Up',
                              style: const TextStyle(
                                color: Color(0xFF00009c),
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: Color(0xFF94A3B8),
        fontWeight: FontWeight.w300,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF00009c), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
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
            builder: (context) => HomeScreen(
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
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccess(String message) {
    if (!mounted) return;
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
