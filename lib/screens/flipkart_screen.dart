import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart';

class FlipkartScreen extends StatefulWidget {
  const FlipkartScreen({super.key});

  @override
  State<FlipkartScreen> createState() => _FlipkartScreenState();
}

class _FlipkartScreenState extends State<FlipkartScreen> {
  // Sample electronics with better images
  final List<Map<String, dynamic>> _electronics = [
    {
      'name': 'Smart TV',
      'price': '₹29,999',
      'originalPrice': '₹35,999',
      'discount': '17% off',
      'image': 'https://images.unsplash.com/photo-1593305841991-05c297ba4575?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1469&q=80',
    },
    {
      'name': 'Bluetooth Speaker',
      'price': '₹1,999',
      'originalPrice': '₹2,999',
      'discount': '33% off',
      'image': 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Smart Watch',
      'price': '₹2,499',
      'originalPrice': '₹3,999',
      'discount': '38% off',
      'image': 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1399&q=80',
    },
    {
      'name': 'Wireless Headphones',
      'price': '₹1,299',
      'originalPrice': '₹1,999',
      'discount': '35% off',
      'image': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
    },
  ];
  
  // Sample smartphones with better images
  final List<Map<String, dynamic>> _smartphones = [
    {
      'name': 'iPhone 15',
      'model': 'Apple iPhone 15',
      'company': 'Apple',
      'price': '₹79,999',
      'originalPrice': '₹89,999',
      'discount': '11% off',
      'image': 'https://images.unsplash.com/photo-1605236453806-6ff36851218e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Samsung Galaxy S24',
      'model': 'Samsung Galaxy S24',
      'company': 'Samsung',
      'price': '₹69,999',
      'originalPrice': '₹79,999',
      'discount': '13% off',
      'image': 'https://images-cdn.ubuy.co.in/67d2b3b530e289257360dbd1-samsung-galaxy-s24-plus-5g-sm-s926b-ds.jpg',
    },
    {
      'name': 'OnePlus 12',
      'model': 'OnePlus 12',
      'company': 'OnePlus',
      'price': '₹54,999',
      'originalPrice': '₹59,999',
      'discount': '8% off',
      'image': 'https://static0.pocketlintimages.com/wordpress/wp-content/uploads/2023/12/oneplus-12-updated-hero-1-1.jpg',
    },
    {
      'name': 'Xiaomi 14',
      'model': 'Xiaomi 14',
      'company': 'Xiaomi',
      'price': '₹49,999',
      'originalPrice': '₹54,999',
      'discount': '9% off',
      'image': 'https://images.unsplash.com/photo-1598327105666-5b89351aff97?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Vivo V29',
      'model': 'Vivo V29',
      'company': 'Vivo',
      'price': '₹39,999',
      'originalPrice': '₹44,999',
      'discount': '11% off',
      'image': 'https://images.unsplash.com/photo-1595941069915-4ebc5197c14a?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Oppo Reno 11',
      'model': 'Oppo Reno 11',
      'company': 'Oppo',
      'price': '₹34,999',
      'originalPrice': '₹39,999',
      'discount': '13% off',
      'image': 'https://i0.wp.com/www.smartprix.com/bytes/wp-content/uploads/2024/01/cover-8.webp?ssl=1&quality=80&w=f',
    },
  ];
  
  // Sample suggested items with better images
  final List<Map<String, dynamic>> _suggestedItems = [
    {
      'name': 'Laptop',
      'price': '₹45,999',
      'originalPrice': '₹55,999',
      'discount': '18% off',
      'image': 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1471&q=80',
    },
    {
      'name': 'Tablet',
      'price': '₹15,999',
      'originalPrice': '₹19,999',
      'discount': '20% off',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRFmoCouCpASJm3A_qLj6cY0uNuW3AqNf76aA&s',
    },
    {
      'name': 'Camera',
      'price': '₹29,999',
      'originalPrice': '₹35,999',
      'discount': '17% off',
      'image': 'https://images.unsplash.com/photo-1516035069371-29a1b244cc32?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
    },
    {
      'name': 'Gaming Console',
      'price': '₹39,999',
      'originalPrice': '₹45,999',
      'discount': '13% off',
      'image': 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
    },
    {
      'name': 'Fitness Tracker',
      'price': '₹2,999',
      'originalPrice': '₹3,999',
      'discount': '25% off',
      'image': 'https://images.unsplash.com/photo-1576243345690-4e4b79b63288?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Power Bank',
      'price': '₹1,299',
      'originalPrice': '₹1,799',
      'discount': '28% off',
      'image': 'https://images.naptol.com/usr/local/csp/staticContent/product_images/horizontal/750x750/PB17-1.jpg',
    },
    {
      'name': 'Bluetooth Earbuds',
      'price': '₹1,499',
      'originalPrice': '₹2,499',
      'discount': '40% off',
      'image': 'https://images.unsplash.com/photo-1572536453806-ac59a8abfa4b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1430&q=80',
    },
    {
      'name': 'Smart Home Device',
      'price': '₹3,999',
      'originalPrice': '₹4,999',
      'discount': '20% off',
      'image': 'https://www.computerhope.com/jargon/s/smart-home.png',
    },
    {
      'name': 'External Hard Drive',
      'price': '₹4,999',
      'originalPrice': '₹5,999',
      'discount': '17% off',
      'image': 'https://www.jiomart.com/images/product/original/rvhugybb0d/storite-2-5-usb-3-0-external-hard-drive-enclosure-for-sata-ssd-hdd-portable-case-cover-support-uasp-upto-6tb-tool-free-installation-black-product-images-orvhugybb0d-p609504718-0-202407151800.jpg?im=Resize=(1000,1000)',
    },
    {
      'name': 'Wireless Mouse',
      'price': '₹899',
      'originalPrice': '₹1,299',
      'discount': '31% off',
      'image': 'https://5.imimg.com/data5/SELLER/Default/2022/10/PV/EV/WE/117485675/seenda-wireless-silent-mouse-with-usb-nano-receiver-1600-dpi-ambidextrous-pc-mac-laptop-black-500x500.jpg',
    },
  ];
  
  // Sample demanding items with better images
  final List<Map<String, dynamic>> _demandingItems = [
    {
      'name': 'True Wireless Earbuds',
      'price': '₹1,299',
      'originalPrice': '₹2,999',
      'discount': '57% off',
      'image': 'https://images.unsplash.com/photo-1572536453806-ac59a8abfa4b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1430&q=80',
    },
    {
      'name': 'Designer Handbag',
      'price': '₹1,999',
      'originalPrice': '₹3,999',
      'discount': '50% off',
      'image': 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Fast Charging Cable',
      'price': '₹299',
      'originalPrice': '₹599',
      'discount': '50% off',
      'image': 'https://cdn.thewirecutter.com/wp-content/media/2022/12/lightningcables-2048px-2460-2x1-1-1.jpg?auto=webp&quality=75&crop=1.91:1&width=1200',
    },
    {
      'name': 'Smartphone Stand',
      'price': '₹199',
      'originalPrice': '₹499',
      'discount': '60% off',
      'image': 'https://cdn.grofers.com/da/cms-assets/cms/product/d2786ee7-eae7-42a7-b2ae-be49475e9185.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final electronicImages = _electronics.map((item) => item['image'] as String).toList();
    final smartphoneImages = _smartphones.map((item) => item['image'] as String).toList();
    final suggestedItemImages = _suggestedItems.map((item) => item['image'] as String).toList();
    final demandingItemImages = _demandingItems.map((item) => item['image'] as String).toList();
    ImageCacheService.preloadImages([
      ...electronicImages,
      ...smartphoneImages,
      ...suggestedItemImages,
      ...demandingItemImages
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flipkart',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color(0xFF2874F0),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Implement search functionality
            },
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  // Implement cart functionality
                },
              ),
              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner with Flipkart branding
            Container(
              height: 180,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF2874F0), Color(0xFF1e5bc6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Flipkart',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'India\'s Largest Online Marketplace',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Shop Now',
                            style: TextStyle(
                              color: Color(0xFF2874F0),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 20,
                    child: Image.network(
                      'https://static-assets-web.flixcart.com/fk-p-linchpin-web/fk-cp-zion/img/flipkart-plus_8d85f4.png',
                      height: 100,
                      width: 100,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const SizedBox(),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Electronics section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2874F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Electronics',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _electronics.length,
                    itemBuilder: (context, index) {
                      final item = _electronics[index];
                      return _buildProductCard(item);
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Smartphones section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2874F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Smartphones',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _smartphones.length,
                    itemBuilder: (context, index) {
                      final phone = _smartphones[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Phone image
                            Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
                              ),
                              child: CachedNetworkImage(
                                imageUrl: phone['image'],
                                fit: BoxFit.contain,
                                placeholder: (context, url) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: Color(0xFF2874F0),
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: Icon(
                                      Icons.image_not_supported,
                                      color: Color(0xFF2874F0),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            // Phone details
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      phone['name'],
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      phone['model'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      phone['company'],
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Text(
                                          phone['price'],
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF2874F0),
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          phone['originalPrice'],
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey,
                                            decoration: TextDecoration.lineThrough,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.red.withOpacity(0.1),
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: Text(
                                            phone['discount'],
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.red,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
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
            
            // Suggested for you section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2874F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Suggested For You',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _suggestedItems.length,
                    itemBuilder: (context, index) {
                      final item = _suggestedItems[index];
                      return _buildProductCard(item);
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            
            // In demand section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF2874F0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'In Demand',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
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
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _demandingItems.length,
                    itemBuilder: (context, index) {
                      final item = _demandingItems[index];
                      return _buildProductCard(item);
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
  
  // Product card widget for consistent design
  Widget _buildProductCard(Map<String, dynamic> item) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: CachedNetworkImage(
                imageUrl: item['image'],
                fit: BoxFit.contain,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF2874F0),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Color(0xFF2874F0),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Text(
                      item['price'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2874F0),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      item['originalPrice'],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item['discount'],
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}