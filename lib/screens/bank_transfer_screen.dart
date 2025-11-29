import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Added for better image loading
import '../services/image_cache_service.dart'; // Import image cache service

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({super.key});

  @override
  State<BankTransferScreen> createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Sample bank data
  final List<Map<String, dynamic>> _banks = [
    {
      'name': 'State Bank of India',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1RFasRoDdumVWeeJco-QlnbnVEbb9BYFP3Q&s',
      'account': 'XXXXXX1234',
    },
    {
      'name': 'HDFC Bank',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrzPShBJ8yWKer7KnP6aofIajMV5-xegeXFA&s',
      'account': 'XXXXXX5678',
    },
    {
      'name': 'ICICI Bank',
      'logo': 'https://pawealth.in/wp-content/uploads/2021/12/icici-bank-ltd-2021.png',
      'account': 'XXXXXX9012',
    },
    {
      'name': 'Axis Bank',
      'logo': 'https://www.axisbank.com/images/default-source/revamp_new/progresswithus/axis-bank-logo-800x533.jpg',
      'account': 'XXXXXX3456',
    },
    {
      'name': 'Punjab National Bank',
      'logo': 'https://static.vecteezy.com/system/resources/previews/020/190/451/non_2x/punjab-national-bank-pnb-bank-logo-free-free-vector.jpg',
      'account': 'XXXXXX7890',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload bank logos for better performance
    final logoUrls = _banks.map((bank) => bank['logo'] as String).toList();
    ImageCacheService.preloadImages(logoUrls);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bank Transfer'),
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
                  hintText: 'Search by bank name or account number',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ),
            
            // UPI Transfer section
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF1E3A8A), width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'UPI Transfer',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Enter UPI ID',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Implement UPI transfer functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Send via UPI',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Your Bank Accounts section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Bank Accounts',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _banks.length,
                    itemBuilder: (context, index) {
                      final bank = _banks[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 15),
                        child: ListTile(
                          leading: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.grey[300]!),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: ImageCacheService.getCachedImage(
                                imageUrl: bank['logo'],
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          title: Text(bank['name']),
                          subtitle: Text(bank['account']),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            // Implement bank account selection functionality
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