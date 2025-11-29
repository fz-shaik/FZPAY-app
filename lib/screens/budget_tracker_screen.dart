import 'package:flutter/material.dart';

class BudgetTrackerScreen extends StatefulWidget {
  const BudgetTrackerScreen({super.key});

  @override
  State<BudgetTrackerScreen> createState() => _BudgetTrackerScreenState();
}

class _BudgetTrackerScreenState extends State<BudgetTrackerScreen> {
  final List<Map<String, dynamic>> _budgetCategories = [
    {
      'name': 'Food & Dining',
      'icon': Icons.restaurant,
      'color': Colors.red,
      'budget': 15000.0,
      'spent': 12450.0,
    },
    {
      'name': 'Shopping',
      'icon': Icons.shopping_cart,
      'color': Colors.blue,
      'budget': 10000.0,
      'spent': 7800.0,
    },
    {
      'name': 'Transport',
      'icon': Icons.directions_car,
      'color': Colors.green,
      'budget': 8000.0,
      'spent': 6200.0,
    },
    {
      'name': 'Entertainment',
      'icon': Icons.movie,
      'color': Colors.purple,
      'budget': 5000.0,
      'spent': 3200.0,
    },
    {
      'name': 'Utilities',
      'icon': Icons.lightbulb,
      'color': Colors.orange,
      'budget': 7000.0,
      'spent': 6800.0,
    },
    {
      'name': 'Health',
      'icon': Icons.local_hospital,
      'color': Colors.teal,
      'budget': 3000.0,
      'spent': 1500.0,
    },
  ];

  double _totalBudget = 0.0;
  double _totalSpent = 0.0;

  @override
  void initState() {
    super.initState();
    _calculateTotals();
  }

  void _calculateTotals() {
    _totalBudget = _budgetCategories.fold(0.0, (sum, item) => sum + item['budget']);
    _totalSpent = _budgetCategories.fold(0.0, (sum, item) => sum + item['spent']);
  }

  double _getPercentage(double spent, double budget) {
    return (spent / budget).clamp(0.0, 1.0);
  }

  String _getStatus(double spent, double budget) {
    double percentage = spent / budget;
    if (percentage >= 1.0) return 'Exceeded';
    if (percentage >= 0.9) return 'Almost Full';
    if (percentage >= 0.7) return 'Warning';
    return 'On Track';
  }

  Color _getStatusColor(double spent, double budget) {
    double percentage = spent / budget;
    if (percentage >= 1.0) return Colors.red;
    if (percentage >= 0.9) return Colors.orange;
    if (percentage >= 0.7) return Colors.yellow;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Tracker'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // Add new budget category
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Add new budget feature coming soon!')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Budget Overview',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Track your spending against budgets',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            // Total Budget Summary
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const Text(
                    'Total Budget',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹${_totalBudget.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSummaryCard('Spent', '₹${_totalSpent.toStringAsFixed(0)}', Colors.white),
                      _buildSummaryCard(
                        'Remaining', 
                        '₹${(_totalBudget - _totalSpent).toStringAsFixed(0)}', 
                        Colors.white70
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  LinearProgressIndicator(
                    value: (_totalSpent / _totalBudget).clamp(0.0, 1.0),
                    backgroundColor: Colors.white30,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${((_totalSpent / _totalBudget) * 100).toStringAsFixed(1)}% used',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Budget Categories
            const Text(
              'Budget Categories',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Column(
              children: _budgetCategories.map((category) {
                double spent = category['spent'];
                double budget = category['budget'];
                double percentage = _getPercentage(spent, budget);
                String status = _getStatus(spent, budget);
                Color statusColor = _getStatusColor(spent, budget);
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.1),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: category['color'].withOpacity(0.1),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Icon(
                              category['icon'],
                              color: category['color'],
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category['name'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '$status • ₹${spent.toStringAsFixed(0)} / ₹${budget.toStringAsFixed(0)}',
                                  style: TextStyle(
                                    color: statusColor,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${(percentage * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value: percentage,
                        backgroundColor: Colors.grey[300],
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
            
            const SizedBox(height: 30),
            
            // Monthly Insights
            const Text(
              'Monthly Insights',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildInsightRow('Highest Spending', 'Food & Dining', Icons.arrow_upward, Colors.red),
                  const SizedBox(height: 15),
                  _buildInsightRow('Lowest Spending', 'Health', Icons.arrow_downward, Colors.green),
                  const SizedBox(height: 15),
                  _buildInsightRow('On Track Categories', '4 of 6', Icons.check_circle, Colors.green),
                  const SizedBox(height: 15),
                  _buildInsightRow('Need Attention', 'Utilities', Icons.warning, Colors.orange),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Set Budget Reminder
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Budget reminder feature coming soon!')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Set Budget Reminder',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInsightRow(String title, String value, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: color,
          ),
        ),
      ],
    );
  }
}