import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
              'Experience fast and secure transactions with multiple payment options. Our real-time payment processing ensures your transactions are completed instantly, 24/7. We support all major payment methods including credit cards, debit cards, net banking, and digital wallets.',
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
              'FZ PAY offers a comprehensive range of financial services including:\n\n'
              '• Mobile Recharge - Recharge your prepaid mobile instantly\n'
              '• DTH Recharge - Pay your DTH bills for all providers\n'
              '• Electricity Bill Payment - Pay electricity bills for all distributors\n'
              '• Water Bill Payment - Settle your water bills with ease\n'
              '• Gas Bill Payment - Pay your gas bills securely\n'
              '• Internet Bill Payment - Settle your broadband and internet bills\n'
              '• Money Transfer - Send money to anyone, anywhere\n'
              '• Investments - Invest in mutual funds and stocks\n'
              '• Loans - Apply for personal, home, and business loans\n'
              '• Insurance - Buy and manage insurance policies\n'
              '• Travel Booking - Book flights, hotels, and buses',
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
              'Your security is our top priority. We implement:\n\n'
              '• Bank-level security encryption to protect your data\n'
              '• Multi-factor authentication for all transactions\n'
              '• Advanced fraud protection systems\n'
              '• PCI DSS compliance for payment security\n'
              '• Biometric authentication options\n'
              '• One-time passwords (OTP) for verification\n'
              '• Secure wallet encryption technology',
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
              'FZ PAY has consistently received excellent ratings from users and industry experts:\n\n'
              '• 4.8/5 stars from over 10,000 verified users\n'
              '• Trusted by millions of customers across the country\n'
              '• Awarded "Best Payment App 2025" by TechFinance Awards\n'
              '• Featured in top 10 financial apps by AppStore and Google Play\n'
              '• Recommended by leading financial experts and advisors',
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
              'We value your feedback and continuously strive to improve:\n\n'
              '• 24/7 customer support through multiple channels\n'
              '• Instant issue resolution with dedicated support team\n'
              '• Regular updates based on user suggestions\n'
              '• User-friendly interface designed for simplicity\n'
              '• Multilingual support for regional languages\n'
              '• Community forums for user discussions',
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
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}