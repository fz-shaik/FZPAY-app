import 'package:flutter/material.dart';
import 'dart:math';

class FinancialInsightsScreen extends StatefulWidget {
  const FinancialInsightsScreen({super.key});

  @override
  State<FinancialInsightsScreen> createState() => _FinancialInsightsScreenState();
}

class _FinancialInsightsScreenState extends State<FinancialInsightsScreen> {
  final List<Map<String, dynamic>> _spendingData = [
    {'category': 'Food & Dining', 'amount': 12450.0, 'color': Colors.red},
    {'category': 'Shopping', 'amount': 7800.0, 'color': Colors.blue},
    {'category': 'Transport', 'amount': 6200.0, 'color': Colors.green},
    {'category': 'Entertainment', 'amount': 3200.0, 'color': Colors.purple},
    {'category': 'Utilities', 'amount': 6800.0, 'color': Colors.orange},
    {'category': 'Health', 'amount': 1500.0, 'color': Colors.teal},
    {'category': 'Education', 'amount': 2500.0, 'color': Colors.indigo},
    {'category': 'Others', 'amount': 3100.0, 'color': Colors.pink},
  ];

  final List<Map<String, dynamic>> _monthlyData = [
    {'month': 'Jan', 'income': 45000.0, 'expense': 38000.0},
    {'month': 'Feb', 'income': 47000.0, 'expense': 41000.0},
    {'month': 'Mar', 'income': 46000.0, 'expense': 39500.0},
    {'month': 'Apr', 'income': 48000.0, 'expense': 42000.0},
    {'month': 'May', 'income': 49000.0, 'expense': 43000.0},
    {'month': 'Jun', 'income': 50000.0, 'expense': 44000.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Insights'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Financial Insights',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Understand your spending patterns',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            // Spending by Category
            const Text(
              'Spending by Category',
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
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildPieChart(),
                  const SizedBox(height: 20),
                  ..._spendingData.map((data) {
                    return _buildCategoryRow(
                      data['category'],
                      data['amount'],
                      data['color'],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Monthly Trends
            const Text(
              'Monthly Trends',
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
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: _buildBarChart(),
            ),
            const SizedBox(height: 30),
            
            // Financial Tips
            const Text(
              'Personalized Tips',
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
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildTipCard(
                    'Reduce Dining Out',
                    'You spend 25% more on dining than average. Try cooking at home more often.',
                    Icons.restaurant,
                    Colors.red,
                  ),
                  const SizedBox(height: 15),
                  _buildTipCard(
                    'Optimize Subscriptions',
                    'Review your subscriptions. You might save ₹1,200/month by canceling unused ones.',
                    Icons.subscriptions,
                    Colors.blue,
                  ),
                  const SizedBox(height: 15),
                  _buildTipCard(
                    'Save More',
                    'Set aside 10% of your income. With your current income, that\'s ₹5,000/month.',
                    Icons.savings,
                    Colors.green,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart() {
    double total = _spendingData.fold(0.0, (sum, item) => sum + item['amount']);
    
    return Container(
      height: 200,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(200, 200),
            painter: PieChartPainter(_spendingData, total),
          ),
          Container(
            width: 100,
            height: 100,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  '₹${total.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryRow(String category, double amount, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              category,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ),
          Text(
            '₹${amount.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    double maxIncome = _monthlyData.map((e) => e['income']).reduce((a, b) => a > b ? a : b);
    double maxExpense = _monthlyData.map((e) => e['expense']).reduce((a, b) => a > b ? a : b);
    double maxValue = max(maxIncome, maxExpense);
    
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: _monthlyData.map((data) {
            double incomeHeight = (data['income'] / maxValue) * 100;
            double expenseHeight = (data['expense'] / maxValue) * 100;
            
            return Column(
              children: [
                Text(
                  data['month'],
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                SizedBox(
                  height: 100,
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: incomeHeight,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: expenseHeight,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '₹${(data['income'] - data['expense']).toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 10,
                    color: (data['income'] - data['expense']) >= 0 
                        ? Colors.green 
                        : Colors.red,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 12,
              height: 12,
              color: Colors.green,
            ),
            const SizedBox(width: 5),
            const Text(
              'Income',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
            const SizedBox(width: 15),
            Container(
              width: 12,
              height: 12,
              color: Colors.red,
            ),
            const SizedBox(width: 5),
            const Text(
              'Expense',
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTipCard(String title, String description, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withOpacity(0.2),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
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
}

class PieChartPainter extends CustomPainter {
  final List<Map<String, dynamic>> data;
  final double total;

  PieChartPainter(this.data, this.total);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 40
      ..strokeCap = StrokeCap.round;
    
    double startAngle = -pi / 2; // Start from top
    
    for (var item in data) {
      final sweepAngle = (item['amount'] / total) * 2 * pi;
      
      paint.color = item['color'];
      
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        paint,
      );
      
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}