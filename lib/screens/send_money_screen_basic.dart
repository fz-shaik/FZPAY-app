import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Added for better image loading
import '../services/image_cache_service.dart'; // Import image cache service
import 'send_money_screen.dart'; // Import the detailed screen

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

  // Function to handle search input changes
  void _onSearchChanged() {
    final query = _searchController.text.trim();
    
    // Check if the query is exactly 10 digits
    if (query.length == 10 && RegExp(r'^[0-9]+$').hasMatch(query)) {
      // Create a default contact with the entered phone number
      setState(() {
        _defaultContact = {
          'name': 'New Contact',
          'phone': query,
          'avatar': 'https://cdn-icons-png.flaticon.com/512/147/147144.png', // Default avatar
          'bank': 'Unknown Bank',
        };
      });
    } else if (query.isEmpty) {
      // Clear the default contact when search is empty
      setState(() {
        _defaultContact = null;
      });
    }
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

  // Function to navigate to send money details screen
  void _navigateToSendMoneyScreen(Map<String, dynamic> contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SendMoneyDetailsScreen(
          name: contact['name'],
          phone: contact['phone'],
          avatar: contact['avatar'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim();
    final filteredContacts = _filterContacts(query);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Money'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search section
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Search by name or phone number',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ),
            
            // Show default contact when 10-digit number is entered
            if (_defaultContact != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New Contact',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 3,
                      margin: const EdgeInsets.only(bottom: 15),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 25,
                          child: ImageCacheService.getCachedImage(
                            imageUrl: _defaultContact!['avatar'],
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(_defaultContact!['name']),
                        subtitle: Text('${_defaultContact!['phone']}\n${_defaultContact!['bank']}'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () => _navigateToSendMoneyScreen(_defaultContact!),
                      ),
                    ),
                  ],
                ),
              ),
            
            // Show filtered contacts or recent contacts
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (query.isNotEmpty && _defaultContact == null)
                    Text(
                      filteredContacts.isEmpty 
                          ? 'No contacts found' 
                          : 'Search Results (${filteredContacts.length})',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  else if (_defaultContact == null)
                    const Text(
                      'Recent Payments',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const SizedBox(height: 15),
                  if (filteredContacts.isNotEmpty && _defaultContact == null)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredContacts.length,
                      itemBuilder: (context, index) {
                        final contact = filteredContacts[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 15),
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 25,
                              child: ImageCacheService.getCachedImage(
                                imageUrl: contact['avatar'],
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(contact['name']),
                            subtitle: Text('${contact['phone']}\n${contact['bank']}'),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () => _navigateToSendMoneyScreen(contact),
                          ),
                        );
                      },
                    )
                  else if (filteredContacts.isEmpty && query.isNotEmpty && _defaultContact == null)
                    Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 50,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'No contacts found',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  // Show recent contacts when search is empty and no default contact
                  if (query.isEmpty && _defaultContact == null)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _contacts.length,
                      itemBuilder: (context, index) {
                        final contact = _contacts[index];
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 3,
                          margin: const EdgeInsets.only(bottom: 15),
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 25,
                              child: ImageCacheService.getCachedImage(
                                imageUrl: contact['avatar'],
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(contact['name']),
                            subtitle: Text('${contact['phone']}\n${contact['bank']}'),
                            trailing: const Icon(Icons.arrow_forward_ios),
                            onTap: () => _navigateToSendMoneyScreen(contact),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}