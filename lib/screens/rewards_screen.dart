import 'package:flutter/material.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  int _points = 1250;
  int _redeemed = 3;

  final List<Map<String, dynamic>> _rewards = [
    {
      'title': '₹50 Cashback',
      'points': 500,
      'description': 'On mobile recharge of ₹299 or more',
      'validity': 'Valid until 31 Dec 2023',
      'icon': Icons.redeem,
      'color': Colors.green,
    },
    {
      'title': '₹100 Cashback',
      'points': 1000,
      'description': 'On electricity bill payment',
      'validity': 'Valid until 31 Dec 2023',
      'icon': Icons.flash_on,
      'color': Colors.blue,
    },
    {
      'title': '₹200 Cashback',
      'points': 2000,
      'description': 'On first shopping transaction',
      'validity': 'Valid until 31 Dec 2023',
      'icon': Icons.shopping_cart,
      'color': Colors.orange,
    },
    {
      'title': 'Free Movie Tickets',
      'points': 1500,
      'description': '2 tickets at anyINOX theater',
      'validity': 'Valid until 31 Dec 2023',
      'icon': Icons.local_movies,
      'color': Colors.purple,
    },
  ];

  final List<Map<String, dynamic>> _history = [
    {
      'title': 'Redeemed ₹100 Cashback',
      'date': '15 Sep, 2023',
      'points': 1000,
      'status': 'Completed',
    },
    {
      'title': 'Earned 250 Points',
      'date': '10 Sep, 2023',
      'points': 250,
      'status': 'Credited',
    },
    {
      'title': 'Redeemed Free Coffee',
      'date': '5 Sep, 2023',
      'points': 100,
      'status': 'Completed',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            // Points Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'Your Reward Points',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '$_points',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.redeem, color: Colors.white),
                      const SizedBox(width: 5),
                      Text(
                        '$_redeemed Rewards Redeemed',
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Tabs
            Container(
              color: Colors.white,
              child: const TabBar(
                indicatorColor: Color(0xFF1E3A8A),
                labelColor: Color(0xFF1E3A8A),
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(text: 'Available Rewards'),
                  Tab(text: 'History'),
                ],
              ),
            ),
            
            // Tab Content
            Expanded(
              child: TabBarView(
                children: [
                  _buildRewardsTab(),
                  _buildHistoryTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _rewards.length,
      itemBuilder: (context, index) {
        final reward = _rewards[index];
        return _buildRewardItem(reward);
      },
    );
  }

  Widget _buildHistoryTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _history.length,
      itemBuilder: (context, index) {
        final item = _history[index];
        return _buildHistoryItem(item);
      },
    );
  }

  Widget _buildRewardItem(Map<String, dynamic> reward) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: reward['color'].withOpacity(0.1),
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(
            reward['icon'],
            color: reward['color'],
          ),
        ),
        title: Text(
          reward['title'],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              reward['description'],
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              reward['validity'],
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A8A),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                '${reward['points']} pts',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 5),
            TextButton(
              onPressed: () {
                // Redeem reward
                if (_points >= reward['points']) {
                  setState(() {
                    _points -= reward['points'] as int;
                    _redeemed++;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Reward redeemed successfully!')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Not enough points to redeem this reward')),
                  );
                }
              },
              child: const Text(
                'Redeem',
                style: TextStyle(
                  color: Color(0xFF1E3A8A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item['title'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                item['date'],
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item['points'] > 0 ? '+' : ''}${item['points']} pts',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: item['points'] > 0 ? Colors.green : Colors.red,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: item['status'] == 'Completed' 
                      ? Colors.green.withOpacity(0.1) 
                      : Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  item['status'],
                  style: TextStyle(
                    color: item['status'] == 'Completed' 
                        ? Colors.green 
                        : Colors.blue,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}