import 'package:flutter/material.dart';
import 'transaction_history_screen.dart';
import '../services/image_cache_service.dart';
import '../services/transaction_service.dart';

class SendMoneyDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> contact;

  const SendMoneyDetailsScreen({super.key, required this.contact});

  @override
  State<SendMoneyDetailsScreen> createState() => _SendMoneyDetailsScreenState();
}

class _SendMoneyDetailsScreenState extends State<SendMoneyDetailsScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  bool _isPayEnabled = false;

  @override
  void initState() {
    super.initState();
    _amountController.addListener(_updatePayButtonState);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _updatePayButtonState() {
    setState(() {
      _isPayEnabled = _amountController.text.isNotEmpty && 
                      (double.tryParse(_amountController.text) ?? 0) > 0;
    });
  }

  void _handlePayment() {
    if (!_isPayEnabled) return;

    // Show Full Screen UPI PIN Modal
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFullUpiPinScreen(),
    );
  }

  Widget _buildFullUpiPinScreen() {
    String currentPin = "";
    return StatefulBuilder(
      builder: (context, setModalState) {
        void _onDigitPressed(String digit) {
          if (currentPin.length < 4) {
            setModalState(() => currentPin += digit);
            if (currentPin.length == 4) {
              Future.delayed(const Duration(milliseconds: 300), () {
                Navigator.pop(context); // Close PIN screen
                _showProcessingAndSuccess();
              });
            }
          }
        }

        void _onBackspace() {
          if (currentPin.isNotEmpty) {
            setModalState(() => currentPin = currentPin.substring(0, currentPin.length - 1));
          }
        }

        return Container(
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E2C),
          ),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'FZ PAY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
              const Spacer(),
              // Payee Info
              Text(
                'Paying to: ${widget.contact['name']}',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              Text(
                '₹${_amountController.text}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              // PIN Dots
              const Text(
                'ENTER 4-DIGIT UPI PIN',
                style: TextStyle(color: Colors.white, fontSize: 14, letterSpacing: 1.5),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  bool isFilled = index < currentPin.length;
                  return Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isFilled ? Colors.white : Colors.transparent,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  );
                }),
              ),
              const Spacer(),
              // Keypad
              _buildNumericKeypad(_onDigitPressed, _onBackspace),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNumericKeypad(Function(String) onDigit, VoidCallback onBackspace) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          _buildKeypadRow(['1', '2', '3'], onDigit, null),
          const SizedBox(height: 25),
          _buildKeypadRow(['4', '5', '6'], onDigit, null),
          const SizedBox(height: 25),
          _buildKeypadRow(['7', '8', '9'], onDigit, null),
          const SizedBox(height: 25),
          _buildKeypadRow([null, '0', 'backspace'], onDigit, onBackspace),
        ],
      ),
    );
  }

  Widget _buildKeypadRow(List<dynamic> items, Function(String) onDigit, VoidCallback? onBackspace) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: items.map((item) {
        if (item == null) {
          return const SizedBox(width: 60);
        }
        if (item == 'backspace') {
          return InkWell(
            onTap: onBackspace,
            child: const SizedBox(
              width: 60,
              child: Icon(Icons.backspace_outlined, color: Colors.white, size: 28),
            ),
          );
        }
        return InkWell(
          onTap: () => onDigit(item.toString()),
          mouseCursor: SystemMouseCursors.click,
          child: SizedBox(
            width: 60,
            child: Text(
              item.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.normal),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showProcessingAndSuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Colors.white),
      ),
    );

    Future.delayed(const Duration(seconds: 2), () {
      // Add transaction to history
      TransactionService.addTransaction(
        name: widget.contact['name'],
        amount: double.tryParse(_amountController.text) ?? 0,
        status: 'Success',
      );

      Navigator.pop(context); // Close loader
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => _buildSuccessBottomSheet(),
      );
    });
  }

  Widget _buildSuccessBottomSheet() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Successful Icon
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 80,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Payment Successful!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '₹${_amountController.text} sent to ${widget.contact['name']}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                color: Color(0xFF475569),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Transaction ID: FZ${DateTime.now().millisecondsSinceEpoch}',
              style: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
            ),
            
            const SizedBox(height: 32),
            
            // Action Buttons Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildQuickAction(
                  icon: Icons.share_outlined,
                  label: 'Share Receipt',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Receipt shared successfully!')),
                    );
                  },
                ),
                _buildQuickAction(
                  icon: Icons.screenshot_outlined,
                  label: 'Screenshot',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Screenshot captured!')),
                    );
                  },
                ),
                _buildQuickAction(
                  icon: Icons.history,
                  label: 'View History',
                  onTap: () {
                     Navigator.pop(context); // Close bottom sheet
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (context) => const TransactionHistoryScreen()),
                     );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close bottom sheet
                Navigator.pop(context); // Go back from details screen
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E3A8A),
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
              child: const Text(
                'DONE',
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.1),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction({required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: const Color(0xFF1E3A8A), size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF1E3A8A),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: ClipOval(
                child: ImageCacheService.getCachedImage(
                  imageUrl: widget.contact['avatar'],
                  fit: BoxFit.cover,
                  width: 36,
                  height: 36,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.contact['name'],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.contact['phone'],
                    style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Centered Amount Entry
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Enter Amount',
                          style: TextStyle(color: Colors.grey, fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              '₹',
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w300,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                            const SizedBox(width: 10),
                            SizedBox(
                              width: 180, // Fixed width to prevent expensive intrinsic calculations
                              child: TextField(
                                controller: _amountController,
                                keyboardType: TextInputType.number,
                                autofocus: true,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E3A8A),
                                ),
                                decoration: const InputDecoration(
                                  hintText: '0',
                                  hintStyle: TextStyle(color: Color(0xFFE2E8F0)),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),
                        TextField(
                          controller: _messageController,
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            hintText: 'Add a message',
                            hintStyle: TextStyle(color: Colors.grey[400]),
                            filled: true,
                            fillColor: const Color(0xFFF1F5F9),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Security Note
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.security, size: 16, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          '100% Secure & Regulated by RBI',
                          style: TextStyle(fontSize: 12, color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Bar with Pay Button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Paying from',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.account_balance, size: 16, color: Color(0xFF1E3A8A)),
                          const SizedBox(width: 4),
                          Text(
                            widget.contact['bank'] ?? 'My Bank Account',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: _isPayEnabled ? _handlePayment : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'PAY ₹${_amountController.text.isEmpty ? "0" : _amountController.text}',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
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
