import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart'; // Import image cache service

class SelfAccountScreen extends StatefulWidget {
  const SelfAccountScreen({super.key});

  @override
  State<SelfAccountScreen> createState() => _SelfAccountScreenState();
}

class _SelfAccountScreenState extends State<SelfAccountScreen> {
  final TextEditingController _searchController = TextEditingController();
  
  // Sample popular banks data with updated logos
  final List<Map<String, dynamic>> _popularBanks = [
    {
      'name': 'State Bank of India',
      'logo': 'https://pbs.twimg.com/profile_images/1742113094246322176/4CfMnC3T_400x400.jpg',
    },
    {
      'name': 'HDFC Bank',
      'logo': 'https://m.greaterkashmir.com/sortd-service/imaginary/v22-01/jpg/medium/high?url=Z3JlYXRlcmthc2htaXItc29ydGQtcHJvLXByb2Qtc29ydGQvbWVkaWExMGY0ZTY1MC03NDIyLTExZWYtYjBiYy02MzljMDFjYjVjZDMuanBn',
    },
    {
      'name': 'ICICI Bank',
      'logo': 'https://pawealth.in/wp-content/uploads/2021/12/icici-bank-ltd-2021-1024x576.png',
    },
    {
      'name': 'Axis Bank',
      'logo': 'https://eu-images.contentstack.com/v3/assets/blt7dacf616844cf077/blt13fea86cb15c61a6/679971ff6c6824228e38b7e9/axis-bank-logo.jpg?width=1280&auto=webp&quality=80&disable=upscale',
    },
    {
      'name': 'Punjab National Bank',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkRM36h2ZkCcxGL4YD4_Bgxr_AdtUn9uxxOA&s',
    },
    {
      'name': 'Bank of Baroda',
      'logo': 'https://i0.wp.com/historyofvadodara.in/wp-content/uploads/bank-of-baroda_2024.jpg?fit=1920%2C1080&ssl=1',
    },
  ];
  
  // Sample all banks data with updated logos
  final List<Map<String, dynamic>> _allBanks = [
    {
      'name': 'State Bank of India',
      'logo': 'https://pbs.twimg.com/profile_images/1742113094246322176/4CfMnC3T_400x400.jpg',
      'branches': '50,000+',
      'locations': 'All over India',
    },
    {
      'name': 'HDFC Bank',
      'logo': 'https://m.greaterkashmir.com/sortd-service/imaginary/v22-01/jpg/medium/high?url=Z3JlYXRlcmthc2htaXItc29ydGQtcHJvLXByb2Qtc29ydGQvbWVkaWExMGY0ZTY1MC03NDIyLTExZWYtYjBiYy02MzljMDFjYjVjZDMuanBn',
      'branches': '15,000+',
      'locations': 'All over India',
    },
    {
      'name': 'ICICI Bank',
      'logo': 'https://pawealth.in/wp-content/uploads/2021/12/icici-bank-ltd-2021-1024x576.png',
      'branches': '12,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Axis Bank',
      'logo': 'https://eu-images.contentstack.com/v3/assets/blt7dacf616844cf077/blt13fea86cb15c61a6/679971ff6c6824228e38b7e9/axis-bank-logo.jpg?width=1280&auto=webp&quality=80&disable=upscale',
      'branches': '8,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Punjab National Bank',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTkRM36h2ZkCcxGL4YD4_Bgxr_AdtUn9uxxOA&s',
      'branches': '10,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Bank of Baroda',
      'logo': 'https://i0.wp.com/historyofvadodara.in/wp-content/uploads/bank-of-baroda_2024.jpg?fit=1920%2C1080&ssl=1',
      'branches': '9,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Canara Bank',
      'logo': 'https://www.varindia.com/storage/news/2025/05/cI6nepNcdvOptI6DFfoq1iwLu77tJLVQUWJDZZxx.webp',
      'branches': '7,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Union Bank of India',
      'logo': 'https://www.adda247.com/jobs/wp-content/uploads/2025/06/04183958/Union-Bank-SO-Recruitment-2025-1.jpg',
      'branches': '11,000+',
      'locations': 'All over India',
    },
    {
      'name': 'Kotak Mahindra Bank',
      'logo': 'https://eu-images.contentstack.com/v3/assets/blt7dacf616844cf077/blt90ee06ed0caf63fd/67998a4b274f951fffce8ec1/J_fxuytW_400x400.png',
      'branches': '3,000+',
      'locations': 'All over India',
    },
    {
      'name': 'IndusInd Bank',
      'logo': 'https://media.licdn.com/dms/image/v2/D4D12AQESboIyp1y40A/article-cover_image-shrink_720_1280/B4DZXbgQhSHAAI-/0/1743144422537?e=2147483647&v=beta&t=FzXuXCEZzMWDUGXrITXAnR0Zj1p6FXlTwimZZ59EsKA',
      'branches': '2,500+',
      'locations': 'All over India',
    },
    {
      'name': 'Yes Bank',
      'logo': 'https://etimg.etb2bimg.com/photo/116285230.cms',
      'branches': '2,000+',
      'locations': 'All over India',
    },
    {
      'name': 'IDBI Bank',
      'logo': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT3qeUOJE3RRoleIucrM-8DFSKnOM7KOD4oaQ&s',
      'branches': '5,000+',
      'locations': 'All over India',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload bank logos for better performance
    final popularBankLogos = _popularBanks.map((bank) => bank['logo'] as String).toList();
    final allBankLogos = _allBanks.map((bank) => bank['logo'] as String).toList();
    ImageCacheService.preloadImages([...popularBankLogos, ...allBankLogos]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Self Account'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Determine responsive layout based on screen size
          final isDesktop = constraints.maxWidth > 900;
          final isTablet = constraints.maxWidth > 600 && constraints.maxWidth <= 900;
          
          return SingleChildScrollView(
            child: Column(
              children: [
                // Bank linked section
                Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Linked Bank Account',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'HDFC Bank',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Account No: XXXXXXXX5678',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'IFSC: HDFC0001234',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Branch: Mumbai Central',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Popular banks section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Popular Banks',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: 100,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _popularBanks.length,
                          itemBuilder: (context, index) {
                            final bank = _popularBanks[index];
                            return Container(
                              width: 100,
                              margin: const EdgeInsets.only(right: 15),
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
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: CachedNetworkImage(
                                      imageUrl: bank['logo'],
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
                                            Icons.account_balance,
                                            color: Color(0xFF1E3A8A),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    bank['name'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // All banks section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'All Banks',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // Implement view all functionality
                            },
                            child: const Text(
                              'View All',
                              style: TextStyle(
                                color: Color(0xFF1E3A8A),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: 'Search banks',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: _allBanks.length,
                        itemBuilder: (context, index) {
                          final bank = _allBanks[index];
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
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: bank['logo'],
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: Icon(
                                        Icons.account_balance,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              title: Text(bank['name']),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Branches: ${bank['branches']}'),
                                  Text('Locations: ${bank['locations']}'),
                                ],
                              ),
                              trailing: const Icon(Icons.arrow_forward_ios),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
