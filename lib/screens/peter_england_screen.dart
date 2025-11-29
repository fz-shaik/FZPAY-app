import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart';

class PeterEnglandScreen extends StatefulWidget {
  const PeterEnglandScreen({super.key});

  @override
  State<PeterEnglandScreen> createState() => _PeterEnglandScreenState();
}

class _PeterEnglandScreenState extends State<PeterEnglandScreen> {
  String _selectedTag = 'All';
  
  // Tags for filtering
  final List<String> _tags = [
    'All',
    'Men',
    'Women',
    'Kids',
    'Formals',
    'Casuals',
    'Party',
  ];
  
  // Sample collections with better clothing images
  final List<Map<String, dynamic>> _collections = [
    {
      'name': 'Men\'s Formal Shirt',
      'price': '₹1,299',
      'originalPrice': '₹1,999',
      'discount': '35% off',
      'image': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1325&q=80',
    },
    {
      'name': 'Women\'s Party Dress',
      'price': '₹2,499',
      'originalPrice': '₹3,999',
      'discount': '38% off',
      'image': 'https://cdn.shopify.com/s/files/1/0049/3649/9315/files/koskii-lavender-glitter-net-designer-gown-gnrm0040890_lavender_1_7_large.jpg?v=1733834885',
    },
    {
      'name': 'Kids Casual T-Shirt',
      'price': '₹599',
      'originalPrice': '₹899',
      'discount': '33% off',
      'image': 'https://tiimg.tistatic.com/fp/1/007/733/kids-casual-wear-round-neck-shorts-sleeves-comfortable-fancy-t-shirt-jeans-486.jpg',
    },
    {
      'name': 'Men\'s Casual Pants',
      'price': '₹1,599',
      'originalPrice': '₹2,299',
      'discount': '30% off',
      'image': 'https://thecollectionindia.com/cdn/shop/collections/8901256588547-0_6.jpg?v=1716479118',
    },
    {
      'name': 'Women\'s Formal Blazer',
      'price': '₹3,299',
      'originalPrice': '₹4,999',
      'discount': '34% off',
      'image': 'https://www.intermod.in/cdn/shop/products/shawl_collar_2_1000x.jpg?v=1551442804',
    },
    {
      'name': 'Kids Party Wear',
      'price': '₹1,299',
      'originalPrice': '₹1,799',
      'discount': '28% off',
      'image': 'https://5.imimg.com/data5/SELLER/Default/2024/11/467671665/OG/KA/SJ/88362639/kids-party-wear.jpg',
    },
    {
      'name': 'Men\'s Formal Pants',
      'price': '₹1,999',
      'originalPrice': '₹2,999',
      'discount': '33% off',
      'image': 'https://images.meesho.com/images/products/142481028/0hhnj_512.webp?width=512',
    },
    {
      'name': 'Women\'s Casual Dress',
      'price': '₹1,799',
      'originalPrice': '₹2,499',
      'discount': '28% off',
      'image': 'https://images.unsplash.com/photo-1525507119028-ed4c629a60a3?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1325&q=80',
    },
    {
      'name': 'Kids Formal T-Shirt',
      'price': '₹799',
      'originalPrice': '₹1,199',
      'discount': '33% off',
      'image': 'https://qikink.com/wp-content/uploads/2024/10/Mesh-kids-t-shit-qikink-sportswear.png',
    },
    {
      'name': 'Men\'s Party Wear',
      'price': '₹2,999',
      'originalPrice': '₹3,999',
      'discount': '25% off',
      'image': 'https://images.unsplash.com/photo-1591047139829-d91aecb6caea?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1325&q=80',
    },
    {
      'name': 'Women\'s Evening Gown',
      'price': '₹4,999',
      'originalPrice': '₹6,999',
      'discount': '29% off',
      'image': 'https://nilormy.com/cdn/shop/files/photo_2024-08-01_18-46-09.jpg?v=1722518441',
    },
    {
      'name': 'Kids Casual Shorts',
      'price': '₹499',
      'originalPrice': '₹699',
      'discount': '29% off',
      'image': 'https://assets.myntassets.com/dpr_1.5,q_30,w_400,c_limit,fl_progressive/assets/images/35795179/2025/8/2/5233f0e3-fe02-4d36-b4db-2d328f8cf2561754141252740-US-Polo-Assn-Kids-Boys-Regular-Fit-Cotton-Cargo-Shorts-13517-1.jpg',
    },
  ];
  
  // Sample offers
  final List<Map<String, dynamic>> _offers = [
    {
      'title': 'Buy 2 Get 1 Free',
      'description': 'On all formal wear',
    },
    {
      'title': 'Flat 40% Off',
      'description': 'On party collection',
    },
    {
      'title': 'Free Shipping',
      'description': 'On orders above ₹999',
    },
    {
      'title': 'Exchange Offer',
      'description': 'Get up to ₹500 off on exchange',
    },
    {
      'title': 'Season Sale',
      'description': 'Up to 50% off on selected items',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final collectionImages = _collections.map((collection) => collection['image'] as String).toList();
    ImageCacheService.preloadImages(collectionImages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peter England'),
        backgroundColor: const Color(0xFF1E3A8A),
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
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Implement cart functionality
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Peter England banner with updated image
            Container(
              height: 200,
              child: CachedNetworkImage(
                imageUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSifRaKg6qX53v81SV43Tt8K6jkxEUvvQ9c6xps3nMaNgypUayuDpTtH0GLU_8mlcB7dBQ&usqp=CAU',
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: const Color(0xFF1E3A8A),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Colors.white,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: const Color(0xFF1E3A8A),
                  child: const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.white,
                      size: 50,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Tags section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _tags.length,
                  itemBuilder: (context, index) {
                    final tag = _tags[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTag = tag;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: _selectedTag == tag
                              ? const Color(0xFF1E3A8A)
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            tag,
                            style: TextStyle(
                              color: _selectedTag == tag
                                  ? Colors.white
                                  : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Collections section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Collections',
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
                      childAspectRatio: 0.8,
                    ),
                    itemCount: _collections.length,
                    itemBuilder: (context, index) {
                      final collection = _collections[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: collection['image'],
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) => Container(
                                    color: Colors.grey[300],
                                    child: const Center(
                                      child: Icon(
                                        Icons.image_not_supported,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    collection['name'],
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
                                        collection['price'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1E3A8A),
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        collection['originalPrice'],
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                          decoration: TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    collection['discount'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Container(
                                    width: double.infinity,
                                    height: 30,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        // Implement add to cart functionality
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1E3A8A),
                                        padding: const EdgeInsets.all(0),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                      ),
                                      child: const Text(
                                        'Add to Cart',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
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
            
            // Offers section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Special Offers',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _offers.length,
                    itemBuilder: (context, index) {
                      final offer = _offers[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                offer['title'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                offer['description'],
                                style: const TextStyle(
                                  fontSize: 14,
                                ),
                              ),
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