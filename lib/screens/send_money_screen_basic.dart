import 'package:flutter/material.dart';
import '../services/image_cache_service.dart'; // Import image cache service

import 'send_money_details_screen.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Sample contact data with better avatar URLs - expanded to 12 contacts
  final List<Map<String, dynamic>> _contacts = [
    {
      'name': 'John Doe',
      'phone': '+91 98765 43210',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
      'bank': 'HDFC Bank',
    },
    {
      'name': 'Jane Smith',
      'phone': '+91 87654 32109',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194938.png',
      'bank': 'ICICI Bank',
    },
    {
      'name': 'Robert Johnson',
      'phone': '+91 76543 21098',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/147/147144.png',
      'bank': 'State Bank of India',
    },
    {
      'name': 'Emily Davis',
      'phone': '+91 65432 10987',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
      'bank': 'Axis Bank',
    },
    {
      'name': 'Michael Brown',
      'phone': '+91 54321 09876',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168739.png',
      'bank': 'Punjab National Bank',
    },
    {
      'name': 'Sarah Wilson',
      'phone': '+91 43210 98765',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194933.png',
      'bank': 'Bank of Baroda',
    },
    {
      'name': 'David Miller',
      'phone': '+91 32109 87654',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168734.png',
      'bank': 'Canara Bank',
    },
    {
      'name': 'Lisa Taylor',
      'phone': '+91 21098 76543',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168731.png',
      'bank': 'Union Bank of India',
    },
    {
      'name': 'James Anderson',
      'phone': '+91 10987 65432',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168729.png',
      'bank': 'Kotak Mahindra Bank',
    },
    {
      'name': 'Maria Garcia',
      'phone': '+91 09876 54321',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168727.png',
      'bank': 'IndusInd Bank',
    },
    {
      'name': 'Thomas Lee',
      'phone': '+91 98765 09876',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168725.png',
      'bank': 'Yes Bank',
    },
    {
      'name': 'Jennifer Clark',
      'phone': '+91 87654 98765',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168723.png',
      'bank': 'IDBI Bank',
    },
  ];

  // List of random users for non-contact payments
  final List<Map<String, String>> _randomUsers = [
    {'name': 'Rahul Sharma', 'avatar': 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png'},
    {'name': 'Priyanka Chopra', 'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194938.png'},
    {'name': 'Amit Patel', 'avatar': 'https://cdn-icons-png.flaticon.com/512/147/147144.png'},
    {'name': 'Sneha Reddy', 'avatar': 'https://cdn-icons-png.flaticon.com/512/149/149071.png'},
    {'name': 'Vikram Singh', 'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168739.png'},
    {'name': 'Anjali Gupta', 'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194933.png'},
  ];

  // Variable to hold the default contact when searching by 10-digit number
  Map<String, dynamic>? _defaultContact;

  @override
  void initState() {
    super.initState();
    // Preload contact images for better performance
    final imageUrls = _contacts.map((contact) => contact['avatar'] as String).toList();
    ImageCacheService.preloadImages(imageUrls);
    
    // Add listener to search controller
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    
    // Check if the query is exactly 10 digits OR a UPI ID (contains @)
    bool isPhoneNumber = query.length == 10 && RegExp(r'^[0-9]+$').hasMatch(query);
    bool isUpiId = query.contains('@') && query.length > 3;

    // Trigger rebuild for every change to ensure filteredContacts is updated
    setState(() {
      if (isPhoneNumber || isUpiId) {
        // Check if contact already exists in _contacts
        final existingContact = _contacts.firstWhere(
          (c) {
            final phone = c['phone'].replaceAll(RegExp(r'[^0-9]'), '');
            return (isPhoneNumber && phone.endsWith(query)) || (isUpiId && c['name'].toLowerCase() == query.toLowerCase());
          },
          orElse: () => {},
        );

        if (existingContact.isEmpty) {
          // Pick a random user profile based on the query (to keep it consistent)
          final randomIdx = query.hashCode.abs() % _randomUsers.length;
          final randomUser = _randomUsers[randomIdx];
          
          _defaultContact = {
            'name': isUpiId ? query : randomUser['name'],
            'phone': isPhoneNumber ? query : 'UPI ID: $query',
            'avatar': randomUser['avatar'],
            'bank': 'Available for UPI Payment',
          };
        } else {
          _defaultContact = null;
        }
      } else {
        _defaultContact = null;
      }
    });
  }

  // Function to filter contacts based on search query
  List<Map<String, dynamic>> _filterContacts(String query) {
    if (query.isEmpty) return _contacts;
    
    // Filter contacts by name or phone number
    return _contacts.where((contact) {
      final name = contact['name'].toString().toLowerCase();
      final phone = contact['phone'].toString().toLowerCase();
      final searchQuery = query.toLowerCase();
      
      return name.contains(searchQuery) || phone.contains(searchQuery);
    }).toList();
  }

  void _navigateToSendMoneyScreen(Map<String, dynamic> contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SendMoneyDetailsScreen(contact: contact),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim();
    final filteredContacts = _filterContacts(query);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Send Money', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Search box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: const Color(0xFF1E3A8A),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Search name or mobile number',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.white.withOpacity(0.2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: const BorderSide(color: Colors.white, width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.white.withOpacity(0.3), width: 1),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              cursorColor: Colors.white,
              cursorWidth: 2,
              textInputAction: TextInputAction.done,
              onSubmitted: (value) {
                if (_defaultContact != null) {
                  _navigateToSendMoneyScreen(_defaultContact!);
                } else if (filteredContacts.length == 1) {
                  _navigateToSendMoneyScreen(filteredContacts.first);
                }
              },
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                // New Number Detected
                if (_defaultContact != null) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Text(
                      'START PAYMENT TO',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () => _navigateToSendMoneyScreen(_defaultContact!),
                    mouseCursor: SystemMouseCursors.click,
                    leading: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A8A).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFF1E3A8A),
                        child: Icon(Icons.person_add, color: Colors.white),
                      ),
                    ),
                    title: Text(
                      _defaultContact!['phone'],
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Text(_defaultContact!['name']),
                    trailing: ElevatedButton(
                      onPressed: () => _navigateToSendMoneyScreen(_defaultContact!),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      child: const Text('PAY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                  ),
                  const Divider(),
                ],
                
                // Contacts Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text(
                    query.isEmpty ? 'RECENT PAYMENTS' : 'SEARCH RESULTS',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                
                if (filteredContacts.isEmpty && query.isNotEmpty && _defaultContact == null)
                  Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        Icon(Icons.search_off, size: 60, color: Colors.grey[200]),
                        const SizedBox(height: 10),
                        const Text('No contacts found', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                else
                  ...filteredContacts.map((contact) {
                    return ListTile(
                      onTap: () => _navigateToSendMoneyScreen(contact),
                      mouseCursor: SystemMouseCursors.click,
                      leading: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.grey[100],
                        child: ClipOval(
                          child: ImageCacheService.getCachedImage(
                            imageUrl: contact['avatar'],
                            fit: BoxFit.cover,
                            width: 44,
                            height: 44,
                          ),
                        ),
                      ),
                      title: Text(
                        contact['name'],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        contact['phone'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: TextButton(
                        onPressed: () => _navigateToSendMoneyScreen(contact),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFF1E3A8A),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: const BorderSide(color: Color(0xFF1E3A8A)),
                          ),
                        ),
                        child: const Text('PAY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      ),
                    );
                  }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}