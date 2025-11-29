class Transaction {
  final String id;
  final String userId;
  final String type; // 'send', 'receive', 'recharge', 'bill_payment', etc.
  final double amount;
  final String description;
  final String status; // 'completed', 'pending', 'failed'
  final DateTime timestamp;
  final String? recipientName;
  final String? recipientAccount;
  final String? category; // 'mobile', 'electricity', 'wifi', etc.

  Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.description,
    required this.status,
    required this.timestamp,
    this.recipientName,
    this.recipientAccount,
    this.category,
  });

  // Convert Transaction to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'amount': amount,
      'description': description,
      'status': status,
      'timestamp': timestamp,
      'recipientName': recipientName,
      'recipientAccount': recipientAccount,
      'category': category,
    };
  }

  // Create Transaction from Map
  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      type: map['type'] ?? '',
      amount: (map['amount'] as num?)?.toDouble() ?? 0.0,
      description: map['description'] ?? '',
      status: map['status'] ?? '',
      timestamp: map['timestamp'] as DateTime? ?? DateTime.now(),
      recipientName: map['recipientName'],
      recipientAccount: map['recipientAccount'],
      category: map['category'],
    );
  }
}