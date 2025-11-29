import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Added for better image loading
import '../services/image_cache_service.dart'; // Import image cache service

class DthPaymentScreen extends StatefulWidget {
  const DthPaymentScreen({super.key});

  @override
  State<DthPaymentScreen> createState() => _DthPaymentScreenState();
}

class _DthPaymentScreenState extends State<DthPaymentScreen> {
  final TextEditingController _subscriberIdController = TextEditingController();
  
  // Popular content sections with images
  final List<Map<String, dynamic>> _popularContent = [
    {
      'title': 'Premium Movies',
      'image': 'https://blogs.windows.com/wp-content/uploads/sites/2/2013/12/EPIX_5F00_1920_5F00_02_5F00_collections_5F00_6_5F00_044D0CD3.png',
    },
    {
      'title': 'Sports Pack',
      'image': 'https://www.photobacks.com/wp-content/uploads/2023/04/Top-Sports-06-19-23.jpg',
    },
    {
      'title': 'Entertainment',
      'image': 'https://cdn.prod.website-files.com/60a75d8226f3295ecacf9e33/64377b3aa352b1517f19c93c_ENG%20Movies%20Pack%20KV.PNG',
    },
    {
      'title': 'Kids Zone',
      'image': 'https://cdn.broadbandtvnews.com/wp-content/uploads/2024/04/15131622/Playkids-TV.jpg',
    },
    {
      'title': 'News Channels',
      'image': 'https://static.toiimg.com/thumb/imgsize-127229,msid-68178413,width-400,resizemode-4/68178413.jpg',
    },
    {
      'title': 'Music Channel',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT4OFsn4NuZe88aI2y_eh2AlsezBwbFqW_0Zw&s',
    },
  ];
  
  // Sample recent bills with detailed information
  final List<Map<String, dynamic>> _recentBills = [
    {
      'dishType': 'Dish TV',
      'referenceId': 'REF123456',
      'receipt': 'RCPT789012',
      'date': '15 Sep 2023',
      'amount': '₹599',
    },
    {
      'dishType': 'Tata Sky',
      'referenceId': 'REF234567',
      'receipt': 'RCPT890123',
      'date': '10 Sep 2023',
      'amount': '₹799',
    },
    {
      'dishType': 'Airtel Digital TV',
      'referenceId': 'REF345678',
      'receipt': 'RCPT901234',
      'date': '05 Sep 2023',
      'amount': '₹499',
    },
    {
      'dishType': 'Dish TV',
      'referenceId': 'REF456789',
      'receipt': 'RCPT012345',
      'date': '01 Sep 2023',
      'amount': '₹699',
    },
    {
      'dishType': 'Tata Sky',
      'referenceId': 'REF567890',
      'receipt': 'RCPT123456',
      'date': '25 Aug 2023',
      'amount': '₹599',
    },
    {
      'dishType': 'Airtel Digital TV',
      'referenceId': 'REF678901',
      'receipt': 'RCPT234567',
      'date': '20 Aug 2023',
      'amount': '₹799',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final contentImages = _popularContent.map((content) => content['image'] as String).toList();
    ImageCacheService.preloadImages(contentImages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DTH Bill Payment'),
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
                controller: _subscriberIdController,
                decoration: const InputDecoration(
                  hintText: 'Enter Subscriber ID',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ),
            
            // Popular content section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Popular Content',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _popularContent.length,
                      itemBuilder: (context, index) {
                        final content = _popularContent[index];
                        return Container(
                          width: 200,
                          margin: const EdgeInsets.only(right: 15),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 3,
                            child: Column(
                              children: [
                                Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                                      child: ImageCacheService.getCachedImage(
                                        imageUrl: content['image'],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    content['title'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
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
            ),
            
            const SizedBox(height: 30),
            
            // DTH bill details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'DTH Bill Details',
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
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Subscriber ID',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'XXXXXXXXXX',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            'Customer Name',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            'John Doe',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            'Bill Amount',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            '₹ 0.00',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            'Due Date',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            '--/--/----',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Proceed to pay button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Implement payment functionality
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Proceed to Pay',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Recent bills with detailed information
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recent Bills',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _recentBills.length,
                    itemBuilder: (context, index) {
                      final bill = _recentBills[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    bill['dishType'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    bill['amount'],
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              Text('Reference ID: ${bill['referenceId']}'),
                              const SizedBox(height: 5),
                              Text('Receipt: ${bill['receipt']}'),
                              const SizedBox(height: 5),
                              Text('Date: ${bill['date']}'),
                            ],
                          ),
                        ),
                      );
                    },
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