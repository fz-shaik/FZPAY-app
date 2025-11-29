import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:async';
import 'welcome_screen.dart';

class BankSelectionScreen extends StatefulWidget {
  final String userName;
  final String userPhone;
  
  const BankSelectionScreen({
    super.key,
    required this.userName,
    required this.userPhone,
  });

  @override
  State<BankSelectionScreen> createState() => _BankSelectionScreenState();
}

class _BankSelectionScreenState extends State<BankSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _banks = [
    {
      'name': 'State Bank of India',
      'code': 'SBI',
      'logo': 'https://pbs.twimg.com/profile_images/1742113094246322176/4CfMnC3T_400x400.jpg',
    },
    {
      'name': 'HDFC Bank',
      'code': 'HDFC',
      'logo': 'https://m.greaterkashmir.com/sortd-service/imaginary/v22-01/jpg/medium/high?url=Z3JlYXRlcmthc2htaXItc29ydGQtcHJvLXByb2Qtc29ydGQvbWVkaWExMGY0ZTY1MC03NDIyLTExZWYtYjBiYy02MzljMDFjYjVjZDMuanBn',
    },
    {
      'name': 'ICICI Bank',
      'code': 'ICICI',
      'logo': 'https://pawealth.in/wp-content/uploads/2021/12/icici-bank-ltd-2021-1024x576.png',
    },
    {
      'name': 'Axis Bank',
      'code': 'AXIS',
      'logo': 'https://eu-images.contentstack.com/v3/assets/blt7dacf616844cf077/blt13fea86cb15c61a6/679971ff6c6824228e38b7e9/axis-bank-logo.jpg?width=1280&auto=webp&quality=80&disable=upscale',
    },
    {
      'name': 'Punjab National Bank',
      'code': 'PNB',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkRM36h2ZkCcxGL4YD4_Bgxr_AdtUn9uxxOA&s',
    },
    {
      'name': 'Bank of Baroda',
      'code': 'BOB',
      'logo': 'https://i0.wp.com/historyofvadodara.in/wp-content/uploads/bank-of-baroda_2024.jpg?fit=1920%2C1080&ssl=1',
    },
    {
      'name': 'Union Bank',
      'code': 'UB',
      'logo': 'https://yt3.googleusercontent.com/sAUzcsfr0JwUZurEmC3O1fCcDnS560CZt8_uYddbYlEoTs3Oyk-YNERBo_KnwxrXqYTTxfhR=s900-c-k-c0x00ffffff-no-rj',
    },
  ];
  
  List<Map<String, dynamic>> _filteredBanks = [];
  String? _selectedBank;
  bool _isLinking = false;

  @override
  void initState() {
    super.initState();
    _filteredBanks = _banks;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterBanks(String query) {
    setState(() {
      _filteredBanks = _banks
          .where((bank) => bank['name'].toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your Bank'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
      ),
      body: _isLinking
          ? _buildLinkingAnimation()
          : _buildBankSelectionContent(),
    );
  }

  Widget _buildBankSelectionContent() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Choose your primary bank for transactions',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 30),
          // Search section
          TextField(
            controller: _searchController,
            onChanged: _filterBanks,
            decoration: const InputDecoration(
              hintText: 'Search by bank name',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'BANKS',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E3A8A),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredBanks.length,
              itemBuilder: (context, index) {
                final bank = _filteredBanks[index];
                final isSelected = _selectedBank == bank['code'];
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: isSelected 
                          ? const Color(0xFF1E3A8A) 
                          : Colors.grey.withOpacity(0.5),
                      width: isSelected ? 2 : 1,
                    ),
                    color: isSelected 
                        ? const Color(0xFF1E3A8A).withOpacity(0.1) 
                        : Colors.white,
                  ),
                  child: ListTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: CachedNetworkImage(
                          imageUrl: bank['logo'],
                          fit: BoxFit.contain,
                          placeholder: (context, url) => const Icon(Icons.account_balance),
                          errorWidget: (context, url, error) => const Icon(Icons.account_balance),
                        ),
                      ),
                    ),
                    title: Text(
                      bank['name'],
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected 
                            ? const Color(0xFF1E3A8A) 
                            : Colors.black,
                      ),
                    ),
                    trailing: isSelected
                        ? const Icon(
                            Icons.check_circle,
                            color: Color(0xFF1E3A8A),
                          )
                        : null,
                    onTap: () {
                      setState(() {
                        _selectedBank = bank['code'];
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20), // Add some space before the button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _selectedBank != null
                  ? () {
                      // Save bank selection and show linking animation
                      _saveBankSelectionAndNavigate();
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Changed from blue to green
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 3,
              ),
              child: const Text(
                'Continue',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20), // Add some space after the button
        ],
      ),
    );
  }

  Widget _buildLinkingAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(
            color: Color(0xFF1E3A8A),
          ),
          const SizedBox(height: 20),
          const Text(
            'Linking your bank account...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'This may take a few seconds',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  void _saveBankSelectionAndNavigate() {
    setState(() {
      _isLinking = true;
    });

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeScreen(
              userName: widget.userName,
              userPhone: widget.userPhone,
            ),
          ),
        );
      }
    });
  }
}