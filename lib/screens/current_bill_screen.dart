import 'package:flutter/material.dart';
// Added for better image loading
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart'; // Import image cache service

class CurrentBillScreen extends StatefulWidget {
  const CurrentBillScreen({super.key});

  @override
  State<CurrentBillScreen> createState() => _CurrentBillScreenState();
}

class _CurrentBillScreenState extends State<CurrentBillScreen> {
  // Sample billers in Andhra Pradesh with specific images
  final List<Map<String, dynamic>> _apBillers = [
    {
      'name': 'Southern Power Distribution',
      'image': 'https://play-lh.googleusercontent.com/HGECKaEVHOLry_pb06FpM0IVT1O10h1yyvRtlmp-p1joVq17e4pRViu7b67J0Eutjfkf',
    },
    {
      'name': 'Eastern Power Distribution',
      'image': 'https://content.jdmagicbox.com/comp/visakhapatnam/p2/0891p8924.8924.090707103358.v9p2/catalogue/eastern-power-distribution-company-of-ap-ltd-corporate-office-seethammapeta-visakhapatnam-electricity-supply-1w14l29.jpg',
    },
    {
      'name': 'Central Power Distribution',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXW-bw1QuWP3-Omaw5dOtGtw9Azu2itUgkXg&s',
    },
    {
      'name': 'Northern Power Distribution',
      'image': 'https://static.wikia.nocookie.net/logopedia/images/e/e2/TSNPDCL.jpeg/revision/latest?cb=20200430201359',
    },
  ];
  
  // Sample all billers with specific companies
  final List<Map<String, dynamic>> _allBillers = [
    {
      'name': 'Tata Power',
      'image': 'https://etimg.etb2bimg.com/photo/107683610.cms',
    },
    {
      'name': 'Adani Electricity',
      'image': 'https://www.sarkaritel.com/wp-content/uploads/2025/01/adani-power.jpg',
    },
    {
      'name': 'Reliance Energy',
      'image': 'https://akjobportal.org/wp-content/uploads/2025/08/IMG-20250905-WA0001.jpg',
    },
    {
      'name': 'BSES Yamuna Power',
      'image': 'https://www.iamrenew.com/wp-content/uploads/2018/07/bypl.png',
    },
    {
      'name': 'Maharashtra State Electricity',
      'image': 'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhlu920ysUEj8mrFtsENnsnTGPmGOK88jLDDUW10meqi9wCczzkIuddIG3EkuXnTGjz0UkD3SwFR8dRHZMi2Mf3pV3Eb2uftbk_92NmhqZ9PDukQCGtpEiWEIEi-u-VnnjksmrgjTyD8YFM/s1600/MAHADISCOM+Maharashtra++6542+Vidyut+Sahayak+Vacancy+2014+&+Online+Application.jpg',
    },
    {
      'name': 'Rajdhani Power',
      'image': 'https://etimg.etb2bimg.com/thumb/msid-76685334,width-1200,resizemode-4/.jpg',
    },
  ];
  
  final TextEditingController _kNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final apBillerImages = _apBillers.map((biller) => biller['image'] as String).toList();
    final allBillerImages = _allBillers.map((biller) => biller['image'] as String).toList();
    ImageCacheService.preloadImages([...apBillerImages, ...allBillerImages]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Current Bill Payment'),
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
                decoration: const InputDecoration(
                  hintText: 'Search billers',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ),
            
            // Billers in Andhra Pradesh
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Billers in Andhra Pradesh',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _apBillers.length,
                    itemBuilder: (context, index) {
                      final biller = _apBillers[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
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
                              child: CachedNetworkImage(
                                imageUrl: biller['image'],
                                fit: BoxFit.contain,
                                placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                                errorWidget: (context, url, error) => const Icon(Icons.error),
                              ),
                            ),
                          ),
                          title: Text(
                            biller['name'],
                            style: const TextStyle(
                              fontSize: 14,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            // Implement biller selection functionality
                          },
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                          isThreeLine: false,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // All Billers
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'All Billers',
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
                      crossAxisCount: 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: _allBillers.length,
                    itemBuilder: (context, index) {
                      final biller = _allBillers[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey[300]!),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: CachedNetworkImage(
                                  imageUrl: biller['image'],
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                                  errorWidget: (context, url, error) => const Icon(Icons.error),
                                ),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              biller['name'],
                              style: const TextStyle(
                                fontSize: 10,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // K Number Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'K Number',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: _kNumberController,
                    decoration: const InputDecoration(
                      hintText: 'Enter K Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Implement K Number submission functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Submit',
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
          ],
        ),
      ),
    );
  }
}