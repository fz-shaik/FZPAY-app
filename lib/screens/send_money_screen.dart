import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/firebase_service.dart';

class SendMoneyDetailsScreen extends StatefulWidget {
  final String name;
  final String phone;
  final String avatar;

  const SendMoneyDetailsScreen({
    super.key,
    required this.name,
    required this.phone,
    required this.avatar,
  });

  @override
  State<SendMoneyDetailsScreen> createState() => _SendMoneyDetailsScreenState();
}

class _SendMoneyDetailsScreenState extends State<SendMoneyDetailsScreen> {
  final TextEditingController _amountController = TextEditingController();
  bool _isAmountEntered = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Money'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView( // Added SingleChildScrollView to fix overflow
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Profile section
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        child: CachedNetworkImage(
                          imageUrl: widget.avatar,
                          placeholder: (context, url) => const CircularProgressIndicator(),
                          errorWidget: (context, url, error) => const Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.phone,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Bank: HDFC Bank',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                      const Text(
                        'Account No: XXXXXXXX5678',
                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Amount entry section
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Enter Amount',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _amountController,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E3A8A),
                        ),
                        decoration: const InputDecoration(
                          hintText: '₹0',
                          border: InputBorder.none,
                        ),
                        onChanged: (value) {
                          setState(() {
                            _isAmountEntered = value.isNotEmpty;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Available Balance: ₹1,25,000',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Send button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isAmountEntered
                      ? () {
                          // Show PIN entry dialog
                          _showPinDialog(context, _amountController.text);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Send Money',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Quick amounts
              const Text(
                'Quick Amounts',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildQuickAmountButton('₹100'),
                  _buildQuickAmountButton('₹500'),
                  _buildQuickAmountButton('₹1000'),
                  _buildQuickAmountButton('₹2000'),
                  _buildQuickAmountButton('₹5000'),
                  _buildQuickAmountButton('₹10000'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildQuickAmountButton(String amount) {
    return ElevatedButton(
      onPressed: () {
        _amountController.text = amount.replaceAll('₹', '');
        setState(() {
          _isAmountEntered = true;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[200],
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Text(amount),
    );
  }

  // Add this method to show PIN dialog
  void _showPinDialog(BuildContext context, String amount) {
    final pinController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Enter 4-Digit PIN'),
          content: TextField(
            controller: pinController,
            keyboardType: TextInputType.number,
            maxLength: 4,
            obscureText: true,
            decoration: const InputDecoration(
              hintText: 'Enter PIN',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                if (pinController.text.length == 4) {
                  Navigator.of(context).pop();
                  // Show success banner
                  _showSuccessBanner(context, amount);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter a 4-digit PIN'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: const Text('Send'),
            ),
          ],
        );
      },
    );
  }

  // Add this method to show success banner
  void _showSuccessBanner(BuildContext context, String amount) {
    final now = DateTime.now();
    final formattedDate = "${now.day}/${now.month}/${now.year}";
    final formattedTime = "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
    
    // Store send money details in Firebase
    FirebaseService().storeSendMoneyDetails(
      senderEmail: 'user@example.com', // In a real app, you would get the actual user's email
      recipientName: widget.name,
      recipientPhone: widget.phone,
      amount: amount,
      timestamp: now.toIso8601String(),
    ).then((stored) {
      if (!stored) {
        // Show error message if data storage failed
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to store transaction data'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }).catchError((error) {
      // Handle any errors during data storage
      print('Error storing send money details: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to store transaction data'),
          backgroundColor: Colors.red,
        ),
      );
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          height: 150,
          padding: const EdgeInsets.all(10),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Money Sent Successfully!',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Amount: ₹$amount',
                    style: const TextStyle(color: Colors.white),
                  ),
                  Text(
                    'Date: $formattedDate',
                    style: const TextStyle(color: Colors.white),
                  ),
                  Text(
                    'Time: $formattedTime',
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          // Implement screenshot functionality
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        },
                        child: const Text(
                          'Take Screenshot',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Implement share receipt functionality
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        },
                        child: const Text(
                          'Share Receipt',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              // Fixed X mark at top right corner as requested
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.red),
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  },
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1), // Show for only 1 second as requested
      ),
    );
  }
}