import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../services/image_cache_service.dart';

class RelianceFreshScreen extends StatefulWidget {
  const RelianceFreshScreen({super.key});

  @override
  State<RelianceFreshScreen> createState() => _RelianceFreshScreenState();
}

class _RelianceFreshScreenState extends State<RelianceFreshScreen> {
  String _selectedCategory = 'All';
  
  // Categories for filtering
  final List<String> _categories = [
    'All',
    'Fresh',
    'Dairy',
    'Snacks',
    'Bakery',
    'Frozen',
    'Organic',
  ];
  
  // Sample price drop items with better grocery images
  final List<Map<String, dynamic>> _priceDropItems = [
    {
      'name': 'Fresh Apples',
      'price': '₹120',
      'originalPrice': '₹150',
      'discount': '20% off',
      'image': 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
    },
    {
      'name': 'Organic Milk',
      'price': '₹45',
      'originalPrice': '₹55',
      'discount': '18% off',
      'image': 'https://images.unsplash.com/photo-1563636619-e9143da7973b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Potato Chips',
      'price': '₹25',
      'originalPrice': '₹35',
      'discount': '29% off',
      'image': 'https://m.media-amazon.com/images/I/514xVUdk6ML._UF894,1000_QL80_.jpg',
    },
    {
      'name': 'Fresh Bread',
      'price': '₹35',
      'originalPrice': '₹45',
      'discount': '22% off',
      'image': 'https://canadianfoodfocus.org/wp-content/uploads/2023/09/Homemade-White-bread.jpg',
    },
    {
      'name': 'Frozen Vegetables',
      'price': '₹99',
      'originalPrice': '₹120',
      'discount': '18% off',
      'image': 'https://upload.wikimedia.org/wikipedia/commons/f/f1/Shelf_of_packs_of_frozen_vegetables.jpg',
    },
    {
      'name': 'Organic Eggs',
      'price': '₹60',
      'originalPrice': '₹75',
      'discount': '20% off',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR6GxnhwtLUP4KhNBBCz98TEfjMkguRXtbI2Q&s',
    },
  ];
  
  // Sample cart items with better images
  final List<Map<String, dynamic>> _cartItems = [
    {
      'name': 'Fresh Tomatoes',
      'price': '₹40',
      'quantity': 2,
      'image': 'https://images.unsplash.com/photo-1518977956812-cd3dbadaaf31?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
    },
    {
      'name': 'Milk Packet',
      'price': '₹22',
      'quantity': 1,
      'image': 'https://images.unsplash.com/photo-1563636619-e9143da7973b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Banana Chips',
      'price': '₹30',
      'quantity': 3,
      'image': 'https://www.beyondsnack.in/cdn/shop/files/3_26ac7f31-f4bf-4de5-8899-ac74eca124e3.png?v=1758704881&width=1200',
    },
    {
      'name': 'Brown Bread',
      'price': '₹35',
      'quantity': 1,
      'image': 'https://cdn.sanity.io/images/2t27tguw/production/09cca2f44fd33b7bede5b3b40cc7d5e2617a907a-515x438.jpg?w=3840&auto=format',
    },
    {
      'name': 'Frozen Peas',
      'price': '₹85',
      'quantity': 1,
      'image': 'https://www.jeyashriskitchen.com/wp-content/uploads/2015/02/Frozen-Peas.jpg',
    },
    {
      'name': 'Organic Honey',
      'price': '₹150',
      'quantity': 1,
      'image': 'https://freshmills.in/cdn/shop/files/organic-honey-576206.png?v=1717362273&width=1214',
    },
    {
      'name': 'Fresh Oranges',
      'price': '₹90',
      'quantity': 2,
      'image': 'https://previews.123rf.com/images/photomaru/photomaru1505/photomaru150500009/39765984-fresh-oranges-isolated-on-white.jpg',
    },
    {
      'name': 'Yogurt Pack',
      'price': '₹50',
      'quantity': 2,
      'image': 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1374&q=80',
    },
    {
      'name': 'Potato Crisps',
      'price': '₹20',
      'quantity': 1,
      'image': 'https://m.media-amazon.com/images/I/514xVUdk6ML._UF894,1000_QL80_.jpg',
    },
    {
      'name': 'Garlic Bread',
      'price': '₹45',
      'quantity': 1,
      'image': 'https://www.locatelli.com/wp-content/uploads/2020/09/locatelli-italian-garlic-bread-recipe-1920-500x500.jpg',
    },
    {
      'name': 'Frozen Chicken',
      'price': '₹180',
      'quantity': 1,
      'image': 'https://tiimg.tistatic.com/fp/2/009/128/frozen-chicken-991.jpg',
    },
    {
      'name': 'Organic Tea',
      'price': '₹120',
      'quantity': 1,
      'image': 'https://theuklooseleafteacompany.co.uk/cdn/shop/articles/organic_tea_picture_e2fd830d-6a41-4699-b923-4a0fd2b56c5d_1024x1024.jpg?v=1593988557',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Preload images for better performance
    final priceDropImages = _priceDropItems.map((item) => item['image'] as String).toList();
    final cartItemImages = _cartItems.map((item) => item['image'] as String).toList();
    ImageCacheService.preloadImages([...priceDropImages, ...cartItemImages]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reliance Fresh'),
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
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '12',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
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
            // Reliance Fresh banner with better image
            SizedBox(
              height: 200,
              child: CachedNetworkImage(
                imageUrl: 'https://images.unsplash.com/photo-1556911220-e15b29be8c8f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80',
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
            
            // Categories section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = category;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: _selectedCategory == category
                              ? const Color(0xFF1E3A8A)
                              : Colors.grey[200],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: _selectedCategory == category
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
            
            // Price drops section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Price Drops',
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
                    itemCount: _priceDropItems.length,
                    itemBuilder: (context, index) {
                      final item = _priceDropItems[index];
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
                                  imageUrl: item['image'],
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
                                          color: Color(0xFF1E3A8A),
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
                                  Text(
                                    item['discount'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  SizedBox(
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
            
            // Cart items section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Your Cart',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _cartItems.length,
                    itemBuilder: (context, index) {
                      final item = _cartItems[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: item['image'],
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
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['name'],
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      '₹${item['price']} × ${item['quantity']}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'Total: ₹${(double.parse(item['price'].substring(1)) * item['quantity']).toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E3A8A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: const Icon(
                                  Icons.delete,
                                  size: 20,
                                  color: Colors.red,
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
            
            // Checkout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Implement checkout functionality
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Proceed to Checkout',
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
          ],
        ),
      ),
    );
  }
}