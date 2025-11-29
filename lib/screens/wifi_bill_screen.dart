import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Added for better image loading
import '../services/image_cache_service.dart'; // Import image cache service
import 'dart:async';

class WifiBillScreen extends StatefulWidget {
  const WifiBillScreen({super.key});

  @override
  State<WifiBillScreen> createState() => _WifiBillScreenState();
}

class _WifiBillScreenState extends State<WifiBillScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late PageController _pageController;
  late Timer _timer;
  int _currentPage = 0;
  
  // Sample WiFi plans
  final List<Map<String, dynamic>> _wifiPlans = [
    {
      'name': 'Basic Plan',
      'speed': '50 Mbps',
      'price': '₹499/month',
      'validity': '30 days',
    },
    {
      'name': 'Standard Plan',
      'speed': '100 Mbps',
      'price': '₹799/month',
      'validity': '30 days',
    },
    {
      'name': 'Premium Plan',
      'speed': '150 Mbps',
      'price': '₹1299/month',
      'validity': '30 days',
    },
    {
      'name': 'Ultra Plan',
      'speed': '200 Mbps',
      'price': '₹1999/month',
      'validity': '30 days',
    },
    {
      'name': 'Business Plan',
      'speed': '300 Mbps',
      'price': '₹2999/month',
      'validity': '30 days',
    },
  ];
  
  // Sample subscriptions with updated images
  final List<Map<String, dynamic>> _subscriptions = [
    {
      'name': 'Amazon Prime',
      'price': '₹179/month',
      'image': 'https://cdn.mos.cms.futurecdn.net/YbwnF4BBRuuffzRduKZNNW-1104-80.jpg',
    },
    {
      'name': 'Hotstar Premium',
      'price': '₹1299/year',
      'image': 'https://static.toiimg.com/photo/msid-100468142/100468142.jpg',
    },
    {
      'name': 'Netflix',
      'price': '₹649/month',
      'image': 'https://www.menosfios.com/wp-content/uploads/2023/03/Netflix-ok.jpg',
    },
    {
      'name': 'Sony',
      'price': '₹999/year',
      'image': 'https://www.sonypicturesnetworksdistribution.com/wp-content/uploads/2023/04/For-Subhadip-Bhattacharyya-Blog-Article.jpg',
    },
  ];
  
  // Sample sponsors
  final List<String> _sponsors = [
    'Jio',
    'Airtel',
    'Hathway',
    'ACT Fibernet',
  ];
  
  // Auto-swiping ads
  final List<Map<String, dynamic>> _ads = [
    {
      'title': 'Amazon Prime',
      'description': 'Enjoy exclusive benefits with Amazon Prime',
      'image': 'https://cdn.mos.cms.futurecdn.net/YbwnF4BBRuuffzRduKZNNW-1104-80.jpg',
    },
    {
      'title': 'Hotstar Premium',
      'description': 'Watch premium content with Hotstar',
      'image': 'https://static.toiimg.com/photo/msid-100468142/100468142.jpg',
    },
    {
      'title': 'Netflix',
      'description': 'Unlimited entertainment with Netflix',
      'image': 'https://www.menosfios.com/wp-content/uploads/2023/03/Netflix-ok.jpg',
    },
    {
      'title': 'Sony',
      'description': 'Premium entertainment with Sony',
      'image': 'https://www.sonypicturesnetworksdistribution.com/wp-content/uploads/2023/04/For-Subhadip-Bhattacharyya-Blog-Article.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0, viewportFraction: 0.85);
    
    // Preload ad images for better performance
    final adImages = _ads.map((ad) => ad['image'] as String).toList();
    ImageCacheService.preloadImages(adImages);
    
    // Auto-swipe every 3 seconds
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (_currentPage < _ads.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeIn,
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WiFi Bill Payment'),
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
                  hintText: 'Search WiFi provider',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                ),
              ),
            ),
            
            // Auto-swiping ads
            SizedBox(
              height: 200,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _ads.length,
                itemBuilder: (context, index) {
                  final ad = _ads[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 5,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: ad['image'],
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                              errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withValues(alpha: 0.7),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 20,
                              left: 20,
                              right: 20,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    ad['title'],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    ad['description'],
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            const SizedBox(height: 30),
            
            // WiFi plans
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'WiFi Plans',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _wifiPlans.length,
                    itemBuilder: (context, index) {
                      final plan = _wifiPlans[index];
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
                            plan['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plan['speed'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                plan['validity'],
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          trailing: Text(
                            plan['price'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                          onTap: () {
                            // Implement plan selection functionality
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Subscriptions with images
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Popular Subscriptions',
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
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 1.5, // Increased aspect ratio to accommodate images
                    ),
                    itemCount: _subscriptions.length,
                    itemBuilder: (context, index) {
                      final subscription = _subscriptions[index];
                      return Container(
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
                            // Subscription image
                            Container(
                              width: 60,
                              height: 40,
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey[300]!),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: subscription['image'],
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => const Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => const Icon(Icons.error, size: 20),
                                ),
                              ),
                            ),
                            Text(
                              subscription['name'],
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              subscription['price'],
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A),
                              ),
                              textAlign: TextAlign.center,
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
            
            // Sponsors
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Our Partners',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _sponsors.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 20),
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.5),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              _sponsors[index],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E3A8A),
                              ),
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
          ],
        ),
      ),
    );
  }
}