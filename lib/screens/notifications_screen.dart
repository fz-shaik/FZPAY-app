import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // Sample data for notifications
  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Cashback Offer',
      'description': 'Get 50₹ cashback on your next recharge',
      'time': '2 hours ago',
      'type': 'cashback',
      'isRead': false,
    },
    {
      'title': 'Refer & Earn',
      'description': 'Refer a friend and get 100₹ instantly',
      'time': '1 day ago',
      'type': 'refer',
      'isRead': true,
    },
    {
      'title': 'Limited Time Offer',
      'description': 'Special discount on bill payments - Valid till tomorrow',
      'time': '2 days ago',
      'type': 'offer',
      'isRead': false,
    },
    {
      'title': 'Reward Expired',
      'description': 'Your 25₹ reward has expired',
      'time': '3 days ago',
      'type': 'expired',
      'isRead': true,
    },
    {
      'title': 'New Cashback',
      'description': '100₹ cashback credited to your account',
      'time': '1 week ago',
      'type': 'cashback',
      'isRead': true,
    },
  ];

  // Sample data for rewards
  final List<Map<String, dynamic>> _rewards = [
    {
      'title': 'Welcome Bonus',
      'description': '100₹ cashback on first transaction',
      'expiry': 'Expires in 5 days',
      'type': 'active',
    },
    {
      'title': 'Recharge Reward',
      'description': '50₹ cashback on mobile recharge',
      'expiry': 'Expires in 2 days',
      'type': 'active',
    },
    {
      'title': 'Bill Payment Offer',
      'description': '25₹ cashback on electricity bill',
      'expiry': 'Expired',
      'type': 'expired',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications & Rewards'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Refer and Get 100 Rupees Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Refer & Get 100₹',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Invite your friends to FZ PAY and earn 100₹ for each successful referral',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E3A8A).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.share,
                          color: Color(0xFF1E3A8A),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Referral Code',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'FZPAY123456',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Implement share functionality
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Share functionality coming soon'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E3A8A),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Share'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Active Rewards Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Active Rewards',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E3A8A),
                ),
              ),
            ),
            
            const SizedBox(height: 15),
            
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: _rewards
                    .where((reward) => reward['type'] == 'active')
                    .map((reward) => _buildRewardTile(reward))
                    .toList(),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Expired Rewards Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Expired Rewards',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ),
            
            const SizedBox(height: 15),
            
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: _rewards
                    .where((reward) => reward['type'] == 'expired')
                    .map((reward) => _buildRewardTile(reward))
                    .toList(),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Notifications Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Recent Notifications',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E3A8A),
                ),
              ),
            ),
            
            const SizedBox(height: 15),
            
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: _notifications.map((notification) => _buildNotificationTile(notification)).toList(),
              ),
            ),
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  
  Widget _buildRewardTile(Map<String, dynamic> reward) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey, width: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: reward['type'] == 'expired' 
                      ? Colors.red.withOpacity(0.1) 
                      : const Color(0xFF1E3A8A).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  reward['type'] == 'expired' ? Icons.timer_off : Icons.card_giftcard,
                  color: reward['type'] == 'expired' 
                      ? Colors.red 
                      : const Color(0xFF1E3A8A),
                  size: 20,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reward['title'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: reward['type'] == 'expired' ? Colors.grey : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      reward['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: reward['type'] == 'expired' ? Colors.grey : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                reward['expiry'],
                style: TextStyle(
                  fontSize: 12,
                  color: reward['type'] == 'expired' ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (reward['type'] != 'expired')
                ElevatedButton(
                  onPressed: () {
                    // Implement redeem functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Redeem functionality coming soon'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Redeem'),
                ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildNotificationTile(Map<String, dynamic> notification) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: notification['isRead'] ? Colors.white : Colors.blue.withOpacity(0.1),
        border: const Border(
          bottom: BorderSide(color: Colors.grey, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getNotificationColor(notification['type']).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getNotificationIcon(notification['type']),
              color: _getNotificationColor(notification['type']),
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification['title'],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: notification['isRead'] ? Colors.black : Colors.black,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  notification['description'],
                  style: TextStyle(
                    fontSize: 14,
                    color: notification['isRead'] ? Colors.grey[600] : Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  notification['time'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  IconData _getNotificationIcon(String type) {
    switch (type) {
      case 'cashback':
        return Icons.account_balance_wallet;
      case 'refer':
        return Icons.share;
      case 'offer':
        return Icons.local_offer;
      case 'expired':
        return Icons.timer_off;
      default:
        return Icons.notifications;
    }
  }
  
  Color _getNotificationColor(String type) {
    switch (type) {
      case 'cashback':
        return Colors.green;
      case 'refer':
        return Colors.blue;
      case 'offer':
        return Colors.orange;
      case 'expired':
        return Colors.red;
      default:
        return const Color(0xFF1E3A8A);
    }
  }
}