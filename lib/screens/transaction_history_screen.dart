import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/transaction.dart' as app_transaction;

class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  State<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedFilter = 'all';
  List<app_transaction.Transaction> _transactions = [];
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    // Simulate loading with dummy data
    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      // Create dummy transactions
      _transactions = [
        app_transaction.Transaction(
          id: '1',
          userId: 'user1',
          type: 'send',
          amount: 500.00,
          description: 'Payment for groceries',
          status: 'completed',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          recipientName: 'Alice Johnson',
        ),
        app_transaction.Transaction(
          id: '2',
          userId: 'user1',
          type: 'receive',
          amount: 1000.00,
          description: 'Salary deposit',
          status: 'completed',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          recipientName: 'Company Inc',
        ),
        app_transaction.Transaction(
          id: '3',
          userId: 'user1',
          type: 'send',
          amount: 200.00,
          description: 'Restaurant bill',
          status: 'failed',
          timestamp: DateTime.now().subtract(const Duration(days: 3)),
          recipientName: 'Burger Palace',
        ),
        app_transaction.Transaction(
          id: '4',
          userId: 'user1',
          type: 'recharge',
          amount: 150.00,
          description: 'Mobile recharge',
          status: 'completed',
          timestamp: DateTime.now().subtract(const Duration(days: 5)),
          recipientName: 'Mobile Recharge',
        ),
      ];
      _isLoading = false;
    });
  }

  List<app_transaction.Transaction> _getFilteredTransactions() {
    if (_selectedFilter == 'all') return _transactions;
    
    return _transactions
        .where((transaction) => transaction.status == _selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    List<app_transaction.Transaction> filteredTransactions = _getFilteredTransactions();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Filter options
          Container(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFilterChip('All', 'all'),
                _buildFilterChip('Success', 'completed'),
                _buildFilterChip('Failed', 'failed'),
              ],
            ),
          ),
          
          // Transaction list
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredTransactions.isEmpty
                    ? const Center(
                        child: Text(
                          'No transactions found',
                          style: TextStyle(fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: filteredTransactions.length,
                        itemBuilder: (context, index) {
                          final transaction = filteredTransactions[index];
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
                              leading: const CircleAvatar(
                                child: Icon(Icons.account_balance),
                              ),
                              title: Text(
                                transaction.recipientName ?? 'Unknown',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    transaction.description,
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    '${transaction.timestamp.day}/${transaction.timestamp.month}/${transaction.timestamp.year} at ${transaction.timestamp.hour}:${transaction.timestamp.minute.toString().padLeft(2, '0')}',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '₹${transaction.amount.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: transaction.status == 'completed' 
                                          ? Colors.green 
                                          : Colors.red,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: transaction.status == 'completed' 
                                          ? Colors.green.withOpacity(0.2) 
                                          : Colors.red.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      transaction.status == 'completed' ? 'Success' : 'Failed',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: transaction.status == 'completed' 
                                            ? Colors.green 
                                            : Colors.red,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String filterValue) {
    return ChoiceChip(
      label: Text(label),
      selected: _selectedFilter == filterValue,
      selectedColor: const Color(0xFF1E3A8A),
      onSelected: (selected) {
        setState(() {
          _selectedFilter = selected ? filterValue : 'all';
        });
      },
    );
  }
}