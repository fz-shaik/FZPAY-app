import 'package:flutter/material.dart';

class RecurringPaymentsScreen extends StatefulWidget {
  const RecurringPaymentsScreen({super.key});

  @override
  State<RecurringPaymentsScreen> createState() => _RecurringPaymentsScreenState();
}

class _RecurringPaymentsScreenState extends State<RecurringPaymentsScreen> {
  final List<Map<String, dynamic>> _recurringPayments = [
    {
      'name': 'Netflix Subscription',
      'amount': 649.00,
      'frequency': 'Monthly',
      'nextDate': '15 Oct, 2023',
      'category': 'Entertainment',
      'icon': Icons.tv,
      'color': Colors.red,
    },
    {
      'name': 'Amazon Prime',
      'amount': 129.00,
      'frequency': 'Annual',
      'nextDate': '22 Nov, 2023',
      'category': 'Shopping',
      'icon': Icons.shopping_cart,
      'color': Colors.blue,
    },
    {
      'name': 'Electricity Bill',
      'amount': 2450.00,
      'frequency': 'Monthly',
      'nextDate': '05 Oct, 2023',
      'category': 'Utilities',
      'icon': Icons.flash_on,
      'color': Colors.orange,
    },
    {
      'name': 'Phone Recharge',
      'amount': 299.00,
      'frequency': 'Monthly',
      'nextDate': '18 Oct, 2023',
      'category': 'Communication',
      'icon': Icons.phone,
      'color': Colors.green,
    },
    {
      'name': 'Gym Membership',
      'amount': 1500.00,
      'frequency': 'Monthly',
      'nextDate': '01 Nov, 2023',
      'category': 'Health',
      'icon': Icons.fitness_center,
      'color': Colors.purple,
    },
  ];

  bool _isEditing = false;

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  void _deletePayment(int index) {
    setState(() {
      _recurringPayments.removeAt(index);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Recurring payment deleted'),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _addNewPayment() {
    // In a real app, this would open a form to add a new payment
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add new recurring payment feature coming soon!'),
        backgroundColor: Color(0xFF1E3A8A),
      ),
    );
  }

  double _getMonthlyTotal() {
    double total = 0;
    for (var payment in _recurringPayments) {
      if (payment['frequency'] == 'Monthly') {
        total += payment['amount'];
      }
    }
    return total;
  }

  double _getThisMonthTotal() {
    // In a real app, this would calculate payments due this month
    return _getMonthlyTotal();
  }

  double _getAnnualTotal() {
    double total = 0;
    for (var payment in _recurringPayments) {
      if (payment['frequency'] == 'Monthly') {
        total += payment['amount'] * 12;
      } else if (payment['frequency'] == 'Annual') {
        total += payment['amount'];
      }
    }
    return total;
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recurring Payments'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.done : Icons.edit),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage Recurring Payments',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              'Automate your regular payments',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            
            // Summary
            Container(
              padding: const EdgeInsets.all(20),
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
                  const Text(
                    'Monthly Total',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₹ ${_getMonthlyTotal().toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSummaryCard('Active', _recurringPayments.length.toString(), Colors.green),
                      _buildSummaryCard('This Month', '₹${_getThisMonthTotal().toStringAsFixed(0)}', Colors.blue),
                      _buildSummaryCard('Annual', '₹${_getAnnualTotal().toStringAsFixed(0)}', Colors.purple),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Recurring Payments List
            const Text(
              'Your Recurring Payments',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Column(
              children: _recurringPayments.asMap().entries.map((entry) {
                int index = entry.key;
                var payment = entry.value;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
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
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: payment['color'].withOpacity(0.1),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Icon(
                        payment['icon'],
                        color: payment['color'],
                      ),
                    ),
                    title: Text(
                      payment['name'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${payment['frequency']} • Next: ${payment['nextDate']}',
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          payment['category'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '₹${payment['amount'].toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (_isEditing)
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deletePayment(index),
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            
            const SizedBox(height: 30),
            
            // Add New Payment Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _addNewPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E3A8A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Add New Recurring Payment',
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
}