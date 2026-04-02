import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionItem {
  final String title;
  final String date;
  final double amount;
  final String status;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  TransactionItem({
    required this.title,
    required this.date,
    required this.amount,
    required this.status,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });
}

class TransactionService {
  static final List<TransactionItem> _transactions = [
    TransactionItem(
      title: 'Transfer to Alex',
      date: 'Oct 24, 2023 • 02:45 PM',
      amount: -4500,
      status: 'Success',
      icon: Icons.sync_alt,
      iconBgColor: Colors.blue[100]!,
      iconColor: Colors.blue[600]!,
    ),
    TransactionItem(
      title: 'Swiggy Order',
      date: 'Oct 23, 2023 • 08:12 PM',
      amount: -1850,
      status: 'Success',
      icon: Icons.restaurant,
      iconBgColor: Colors.orange[100]!,
      iconColor: Colors.orange[600]!,
    ),
    TransactionItem(
      title: 'Wallet Recharge',
      date: 'Oct 23, 2023 • 11:30 AM',
      amount: 10000,
      status: 'Success',
      icon: Icons.bolt,
      iconBgColor: const Color(0xFF00009c).withOpacity(0.1),
      iconColor: const Color(0xFF00009c),
    ),
  ];

  static List<TransactionItem> get transactions => List.from(_transactions.reversed);

  static void addTransaction({
    required String name,
    required double amount,
    required String status,
  }) {
    final now = DateTime.now();
    final formatter = DateFormat('MMM dd, yyyy • hh:mm a');
    
    _transactions.add(
      TransactionItem(
        title: 'Transfer to $name',
        date: formatter.format(now),
        amount: -amount,
        status: status,
        icon: Icons.sync_alt,
        iconBgColor: Colors.blue[100]!,
        iconColor: Colors.blue[600]!,
      ),
    );
  }
}
