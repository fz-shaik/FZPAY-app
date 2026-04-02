import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF00009C)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Mark all as read',
              style: TextStyle(
                color: Color(0xFF00009C),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Colors.grey[200],
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSectionHeader('Today'),
            _buildNotificationItem(
              icon: Icons.check_circle,
              iconColor: Colors.green,
              bgColor: Colors.green[50]!,
              title: 'Transaction Successful',
              time: '2M AGO',
              message: '₹500 sent to Rahul. Transaction ID: #FZ78210.',
              isUnread: false,
            ),
            _buildNotificationItem(
              icon: Icons.account_balance_wallet,
              iconColor: Colors.amber[700]!,
              bgColor: Colors.amber[50]!,
              title: 'Cashback Received',
              time: '1H AGO',
              message: '₹50 credited to your wallet for your last recharge.',
              isUnread: false,
            ),
            _buildNotificationItem(
              icon: Icons.report,
              iconColor: Colors.red,
              bgColor: Colors.red[50]!,
              title: 'Security Alert',
              time: 'NEW',
              message: 'New login detected from a new device. If this wasn\'t you, please secure your account.',
              isUnread: true,
              extraAction: 'SECURE ACCOUNT',
              isHighAlert: true,
            ),
            _buildSectionHeader('Yesterday'),
            _buildNotificationItem(
              icon: Icons.local_offer,
              iconColor: Colors.indigo,
              bgColor: Colors.indigo[50]!,
              title: 'New Offer',
              time: 'YESTERDAY',
              message: 'Get 20% off on your first flight booking with FZPAY Travel.',
              isUnread: false,
            ),
            _buildNotificationItem(
              icon: Icons.system_update,
              iconColor: Colors.grey[600]!,
              bgColor: Colors.grey[200]!,
              title: 'App v2.4 Now Live',
              time: 'YESTERDAY',
              message: 'Enjoy faster bill payments and a brand new dark mode experience in the latest update.',
              isUnread: false,
            ),
            _buildSectionHeader('Earlier this week'),
            _buildNotificationItem(
              icon: Icons.shopping_bag,
              iconColor: const Color(0xFF00009C),
              bgColor: const Color(0xFF00009C).withValues(alpha: 0.1),
              title: 'Payment to Starbucks',
              time: '3 DAYS AGO',
              message: '₹240 paid for your morning coffee. Transaction ID: #FZ99281.',
              isUnread: false,
            ),
            const SizedBox(height: 32),
            const Text(
              'Showing notifications from the last 30 days',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey[300]!),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                'Notification Settings',
                style: TextStyle(
                  color: Color(0xFF00009C),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFFF1F5F9),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 11,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required String time,
    required String message,
    bool isUnread = false,
    String? extraAction,
    bool isHighAlert = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isHighAlert ? Colors.red.withValues(alpha: 0.02) : Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey[100]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: isUnread && isHighAlert ? Colors.red : Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
                if (extraAction != null) ...[
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      extraAction,
                      style: const TextStyle(
                        color: Color(0xFF00009C),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
