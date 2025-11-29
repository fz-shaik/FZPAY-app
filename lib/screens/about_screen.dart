import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About FZ PAY'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'FZ PAY - Your Trusted Payment Partner',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E3A8A),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Online Payments:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '- Fast and secure transactions\n'
              '- Multiple payment options\n'
              '- Real-time payment processing\n'
              '- 24/7 payment availability\n'
              '- Instant payment confirmations',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Services:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '- Mobile Recharge\n'
              '- DTH Recharge\n'
              '- Electricity Bill Payment\n'
              '- Water Bill Payment\n'
              '- Gas Bill Payment\n'
              '- Internet Bill Payment\n'
              '- Money Transfer\n'
              '- Investments\n'
              '- Loans\n'
              '- Insurance\n'
              '- Travel Booking',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Easy and Secure Payments:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '- Bank-level security encryption\n'
              '- Multi-factor authentication\n'
              '- Fraud protection systems\n'
              '- PCI DSS compliance\n'
              '- Biometric authentication\n'
              '- One-time passwords (OTP)\n'
              '- Secure wallet encryption',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Ratings:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '- 4.8/5 stars from 10,000+ users\n'
              '- Trusted by millions of customers\n'
              '- Awarded "Best Payment App 2025"\n'
              '- Featured in top financial apps\n'
              '- Recommended by financial experts',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            const Text(
              'Feedback:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '- 24/7 customer support\n'
              '- Instant issue resolution\n'
              '- Continuous improvements based on user feedback\n'
              '- Regular app updates\n'
              '- User-friendly interface\n'
              '- Multilingual support',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text(
                  'Back to Home',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}