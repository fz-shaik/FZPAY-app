import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart'; // Import image cache service

class MobileRechargeNewScreen extends StatefulWidget {
  const MobileRechargeNewScreen({super.key});

  @override
  State<MobileRechargeNewScreen> createState() => _MobileRechargeNewScreenState();
}

class _MobileRechargeNewScreenState extends State<MobileRechargeNewScreen> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _searchController = TextEditingController(); // Added for search functionality
  String? _selectedSim;
  
  // Sample recent recharges data with profile images
  final List<Map<String, dynamic>> _recentRecharges = [
    {
      'number': '9876543210',
      'operator': 'Jio',
      'amount': '₹299',
      'date': '15 Sep, 2023',
      'profile': 'https://randomuser.me/api/portraits/men/1.jpg', // Male profile
    },
    {
      'number': '9876543211',
      'operator': 'Airtel',
      'amount': '₹199',
      'date': '10 Sep, 2023',
      'profile': 'https://randomuser.me/api/portraits/women/1.jpg', // Female profile
    },
    {
      'number': '9876543212',
      'operator': 'VI',
      'amount': '₹399',
      'date': '05 Sep, 2023',
      'profile': 'https://randomuser.me/api/portraits/men/2.jpg', // Male profile
    },
    {
      'number': '9876543213',
      'operator': 'BSNL',
      'amount': '₹149',
      'date': '01 Sep, 2023',
      'profile': 'https://randomuser.me/api/portraits/women/2.jpg', // Female profile
    },
    {
      'number': '9876543214',
      'operator': 'Jio',
      'amount': '₹599',
      'date': '25 Aug, 2023',
      'profile': 'https://randomuser.me/api/portraits/men/3.jpg', // Male profile
    },
    {
      'number': '9876543215',
      'operator': 'Airtel',
      'amount': '₹249',
      'date': '20 Aug, 2023',
      'profile': 'https://randomuser.me/api/portraits/women/3.jpg', // Female profile
    },
    {
      'number': '9876543216',
      'operator': 'VI',
      'amount': '₹349',
      'date': '15 Aug, 2023',
      'profile': 'https://randomuser.me/api/portraits/men/4.jpg', // Male profile
    },
    {
      'number': '9876543217',
      'operator': 'BSNL',
      'amount': '₹199',
      'date': '10 Aug, 2023',
      'profile': 'https://randomuser.me/api/portraits/women/4.jpg', // Female profile
    },
  ];
  
  // Sample contacts data for search functionality
  final List<Map<String, dynamic>> _contacts = [
    {
      'name': 'John Doe',
      'phone': '9876543210',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
    },
    {
      'name': 'Jane Smith',
      'phone': '8765432109',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194938.png',
    },
    {
      'name': 'Robert Johnson',
      'phone': '7654321098',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/147/147144.png',
    },
    {
      'name': 'Emily Davis',
      'phone': '6543210987',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/149/149071.png',
    },
    {
      'name': 'Michael Brown',
      'phone': '5432109876',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/168/168739.png',
    },
    {
      'name': 'Sarah Wilson',
      'phone': '4321098765',
      'avatar': 'https://cdn-icons-png.flaticon.com/512/194/194933.png',
    },
  ];
  
  // Filtered list for search results
  List<Map<String, dynamic>> _filteredContacts = [];
  
  // Sample data plans
  final List<Map<String, dynamic>> _dataPlans = [
    {
      'title': 'Jio ₹299',
      'description': '2GB/day, 84 days',
      'benefits': 'Unlimited calls, 100 SMS/day',
    },
    {
      'title': 'Airtel ₹199',
      'description': '1.5GB/day, 28 days',
      'benefits': 'Unlimited calls, 100 SMS/day',
    },
    {
      'title': 'VI ₹399',
      'description': '3GB/day, 56 days',
      'benefits': 'Unlimited calls, 100 SMS/day',
    },
    {
      'title': 'BSNL ₹149',
      'description': '1GB/day, 28 days',
      'benefits': 'Unlimited calls, 50 SMS/day',
    },
  ];
  
  // Sample annual packs
  final List<Map<String, dynamic>> _annualPacks = [
    {
      'title': 'Jio Annual Pack',
      'description': '₹2500 for 365 days',
      'benefits': '2GB/day, Unlimited calls',
    },
    {
      'title': 'Airtel Annual Pack',
      'description': '₹2200 for 365 days',
      'benefits': '1.5GB/day, Unlimited calls',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final profileImages = _recentRecharges.map((recharge) => recharge['profile'] as String).toList();
    final networkImages = [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Jio_Logo.svg/1200px-Jio_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Airtel_Logo.svg/1200px-Airtel_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Vodafone_Idea_Logo.svg/1200px-Vodafone_Idea_Logo.svg.png',
      'https://upload.wikimedia.org/wikipedia/en/thumb/1/19/BSNL_Logo.svg/1200px-BSNL_Logo.svg.png',
    ];
    final contactImages = _contacts.map((contact) => contact['avatar'] as String).toList();
    ImageCacheService.preloadImages([...profileImages, ...networkImages, ...contactImages]);
    
    // Initialize filtered contacts
    _filteredContacts = List.from(_contacts);
  }
  
  // Function to filter contacts based on search query
  void _filterContacts(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredContacts = List.from(_contacts);
      });
      return;
    }
    
    setState(() {
      _filteredContacts = _contacts.where((contact) {
        final name = contact['name'].toString().toLowerCase();
        final phone = contact['phone'].toString().toLowerCase();
        final searchQuery = query.toLowerCase();
        
        return name.contains(searchQuery) || phone.contains(searchQuery);
      }).toList();
    });
  }
  
  // Function to trace contact name by phone number
  String _getContactNameByPhone(String phoneNumber) {
    final contact = _contacts.firstWhere(
      (contact) => contact['phone'] == phoneNumber,
      orElse: () => {'name': phoneNumber}, // Return phone number if contact not found
    );
    return contact['name'];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile Recharge'),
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
            // Banner
            Container(
              height: 150,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                ),
              ),
              child: const Center(
                child: Text(
                  'Mobile Recharge',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            
            // Search by mobile number section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search field for contacts
                  const Text(
                    'Search Contacts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _searchController,
                    onChanged: _filterContacts,
                    decoration: const InputDecoration(
                      hintText: 'Search by name or phone number',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Display search results
                  if (_searchController.text.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Search Results',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          height: 150,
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
                          child: _filteredContacts.isEmpty
                              ? const Center(
                                  child: Text(
                                    'No contacts found',
                                    style: TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: _filteredContacts.length,
                                  itemBuilder: (context, index) {
                                    final contact = _filteredContacts[index];
                                    return ListTile(
                                      leading: CircleAvatar(
                                        radius: 20,
                                        child: ImageCacheService.getCachedImage(
                                          imageUrl: contact['avatar'],
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      title: Text(contact['name']),
                                      subtitle: Text(contact['phone']),
                                      onTap: () {
                                        // Set the selected contact's phone number in the mobile field
                                        _mobileController.text = contact['phone'];
                                        _searchController.clear();
                                        setState(() {
                                          _filteredContacts = List.from(_contacts);
                                        });
                                      },
                                    );
                                  },
                                ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  
                  // Mobile Number input
                  const Text(
                    'Mobile Number',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _mobileController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: 'Enter mobile number',
                      prefixText: '+91 ',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Select SIM brand
                  const Text(
                    'Select SIM Brand',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      final simBrands = ['Jio', 'Airtel', 'VI', 'BSNL'];
                      final simLogos = [
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/f/f7/Jio_Logo.svg/1200px-Jio_Logo.svg.png',
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3b/Airtel_Logo.svg/1200px-Airtel_Logo.svg.png',
                        'https://upload.wikimedia.org/wikipedia/commons/thumb/8/83/Vodafone_Idea_Logo.svg/1200px-Vodafone_Idea_Logo.svg.png',
                        'https://upload.wikimedia.org/wikipedia/en/thumb/1/19/BSNL_Logo.svg/1200px-BSNL_Logo.svg.png',
                      ];
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedSim = simBrands[index];
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _selectedSim == simBrands[index]
                                ? const Color(0xFF1E3A8A).withOpacity(0.1)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _selectedSim == simBrands[index]
                                  ? const Color(0xFF1E3A8A)
                                  : Colors.grey.withOpacity(0.5),
                              width: _selectedSim == simBrands[index] ? 2 : 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: simLogos[index],
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: CircularProgressIndicator(
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: Icon(
                                        Icons.signal_cellular_alt,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                simBrands[index],
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: _selectedSim == simBrands[index]
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: _selectedSim == simBrands[index]
                                      ? const Color(0xFF1E3A8A)
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Recent recharges
                  const Text(
                    'Recent Recharges',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _recentRecharges.length,
                    itemBuilder: (context, index) {
                      final recharge = _recentRecharges[index];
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
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: CachedNetworkImage(
                              imageUrl: recharge['profile'],
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: Colors.grey[300],
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF1E3A8A),
                                  ),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: Colors.grey[300],
                                child: const Center(
                                  child: Icon(
                                    Icons.person,
                                    color: Color(0xFF1E3A8A),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          title: Text(
                            _getContactNameByPhone(recharge['number']), // Show contact name if available
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '${recharge['number']} • ${recharge['operator']} • ${recharge['date']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          trailing: Text(
                            recharge['amount'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                          onTap: () {
                            // Implement recharge again functionality
                            _mobileController.text = recharge['number'];
                            setState(() {
                              _selectedSim = recharge['operator'];
                            });
                          },
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Popular data plans
                  const Text(
                    'Popular Data Plans',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _dataPlans.length,
                    itemBuilder: (context, index) {
                      final plan = _dataPlans[index];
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
                          title: Text(
                            plan['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plan['description'],
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                plan['benefits'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E3A8A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Recharge',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          onTap: () {
                            // Implement recharge plan functionality
                          },
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Annual packs
                  const Text(
                    'Annual Packs',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _annualPacks.length,
                    itemBuilder: (context, index) {
                      final pack = _annualPacks[index];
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
                          title: Text(
                            pack['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pack['description'],
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                              ),
                              Text(
                                pack['benefits'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E3A8A),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Recharge',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          onTap: () {
                            // Implement recharge pack functionality
                          },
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