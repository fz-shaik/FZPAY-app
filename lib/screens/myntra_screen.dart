import 'package:flutter/material.dart';

class MyntraScreen extends StatelessWidget {
  const MyntraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Navigation Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey[100]!,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Color(0xFF00009C),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Flexible(
                          child: RichText(
                            overflow: TextOverflow.ellipsis,
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'FZPAY ',
                                  style: TextStyle(
                                      color: Color(0xFF00009C),
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -1),
                                ),
                                TextSpan(
                                  text: '| FASHION',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.search, color: Colors.black87),
                      const SizedBox(width: 20),
                      const Icon(Icons.favorite_border, color: Colors.black87),
                      const SizedBox(width: 20),
                      Stack(
                        children: [
                          const Icon(Icons.shopping_bag_outlined,
                              color: Colors.black87),
                          Positioned(
                            top: -1,
                            right: -1,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: const BoxDecoration(
                                color: Color(0xFF00009C),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  '2',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Editorial Hero / Elite Selection
                    Stack(
                      children: [
                        Container(
                          height: MediaQuery.of(context).size.height * 0.65,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/myntra/hero.jpg'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          height: MediaQuery.of(context).size.height * 0.65,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withOpacity(0.6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 48,
                          left: 32,
                          right: 32,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                               const FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'SUMMER COLLECTION 2024',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 4,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  'Elite Selection',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.w300,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00009C),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32, vertical: 16),
                                  shape: const RoundedRectangleBorder(),
                                  textStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 2,
                                  ),
                                ),
                                child: const Text('EXPLORE NOW'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    // Premium Categories Swiper
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey[100]!,
                          ),
                        ),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            _buildCategoryButton('Luxe', isSelected: true),
                            const SizedBox(width: 12),
                            _buildCategoryButton('Premium Cotton Set'),
                            const SizedBox(width: 12),
                            _buildCategoryButton('Structured Blazer Suit'),
                            const SizedBox(width: 12),
                            _buildCategoryButton('Silk Edits'),
                            const SizedBox(width: 12),
                            _buildCategoryButton('Designer Wear'),
                          ],
                        ),
                      ),
                    ),
                    // Brand of the Day
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 48),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Brand of the Day',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w300,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    width: 48,
                                    height: 2,
                                    color: const Color(0xFF00009C),
                                  ),
                                ],
                              ),
                              Container(
                                decoration: const BoxDecoration(
                                  border: Border(
                                    bottom: BorderSide(
                                      color: Color(0xFF00009C),
                                      width: 1,
                                    ),
                                  ),
                                ),
                                padding: const EdgeInsets.only(bottom: 4),
                                child: const Text(
                                  'VIEW GALLERY',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.5,
                                    color: Color(0xFF00009C),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),
                          _buildBrandCard(
                            imageUrl: 'assets/images/myntra/brand_armani.jpg',
                            brandName: 'ARMANI EXCHANGE',
                            subText: 'Elevated Classics',
                          ),
                          const SizedBox(height: 16),
                          _buildBrandCard(
                            imageUrl: 'assets/images/myntra/brand_ralph.jpg',
                            brandName: 'RALPH LAUREN',
                            subText: 'Modern Heritage',
                          ),
                        ],
                      ),
                    ),
                    // Curated for You
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      color: const Color(0xFFF8FAFC),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Curated for You',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.black87,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Personalized luxury picks based on your style.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              children: [
                                _buildCuratedItem(
                                  imageUrl: 'assets/images/myntra/curated_hm.jpg',
                                  brand: 'H&M Premium',
                                  title: 'Silk-blend Maxi Dress',
                                  price: '₹12,999',
                                  oldPrice: '₹18,000',
                                ),
                                const SizedBox(width: 24),
                                _buildCuratedItem(
                                  imageUrl: 'assets/images/myntra/curated_massimo.jpg',
                                  brand: 'Massimo Dutti',
                                  title: 'Structured Wool Blazer',
                                  price: '₹24,500',
                                ),
                                const SizedBox(width: 24),
                                _buildCuratedItem(
                                  imageUrl: 'assets/images/myntra/curated_coach.jpg',
                                  brand: 'Coach',
                                  title: 'Tabby Shoulder Bag 26',
                                  price: '₹45,000',
                                ),
                                const SizedBox(width: 24),
                                _buildCuratedItem(
                                  imageUrl: 'assets/images/myntra/curated_zara.jpg',
                                  brand: 'ZARA Origins',
                                  title: 'Floral Print Midi Dress',
                                  price: '₹8,990',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // New Arrivals
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 64),
                      child: Column(
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'NEW ARRIVALS',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 8,
                                  color: Colors.black87,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Freshly curated pieces for your wardrobe',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 48),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: GridView.count(
                              crossAxisCount: 2,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              mainAxisSpacing: 32,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.65,
                              children: [
                                _buildNewArrivalItem(
                                  imageUrl: 'assets/images/myntra/arrival_mango.jpg',
                                  brand: 'Mango',
                                  title: 'Pleated Satin Skirt',
                                  price: '₹5,590',
                                  isNew: true,
                                ),
                                _buildNewArrivalItem(
                                  imageUrl: 'assets/images/myntra/arrival_uniqlo.jpg',
                                  brand: 'Uniqlo U',
                                  title: 'Premium Linen Shirt',
                                  price: '₹3,990',
                                ),
                                _buildNewArrivalItem(
                                  imageUrl: 'assets/images/myntra/arrival_mejuri.jpg',
                                  brand: 'Mejuri',
                                  title: 'Gold Dôme Hoops',
                                  price: '₹14,200',
                                ),
                                _buildNewArrivalItem(
                                  imageUrl: 'assets/images/myntra/arrival_steve.jpg',
                                  brand: 'Steve Madden',
                                  title: 'Chain Leather Loafers',
                                  price: '₹9,999',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Newsletter
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
                      color: const Color(0xFF00009C),
                      child: Column(
                        children: [
                           const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'JOIN THE ELITE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 8,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Get exclusive access to pre-launch collections and private sales events curated for FZPAY members.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(height: 32),
                          TextField(
                            decoration: InputDecoration(
                              hintText: 'Your email address',
                              hintStyle: const TextStyle(
                                  color: Colors.white54, fontSize: 14),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.1),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.zero,
                                borderSide: BorderSide(
                                    color: Colors.white.withOpacity(0.2)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.zero,
                                borderSide: BorderSide(
                                    color: Colors.white.withOpacity(0.2)),
                              ),
                            ),
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: const Color(0xFF00009C),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: const RoundedRectangleBorder(),
                                textStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                              child: const Text('SUBSCRIBE'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 64),
                    // Footer
                    Container(
                      color: const Color(0xFFF8FAFC),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 48),
                      child: Column(
                        children: [
                          RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(
                                  text: 'FZPAY ',
                                  style: TextStyle(
                                      color: Color(0xFF00009C),
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -1),
                                ),
                                TextSpan(
                                  text: '| FASHION',
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('RETURNS',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2)),
                              SizedBox(width: 24),
                              Text('SHIPPING',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2)),
                              SizedBox(width: 24),
                              Text('PRIVACY',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 2)),
                            ],
                          ),
                          const SizedBox(height: 32),
                          const Text(
                            '© 2024 FZPAY FASHION MARKETPLACE. ALL RIGHTS RESERVED.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 10,
                              letterSpacing: 2,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF00009C) : Colors.white,
        border: Border.all(
          color: isSelected ? const Color(0xFF00009C) : Colors.grey[200]!,
        ),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[600],
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _buildBrandCard(
      {required String imageUrl,
      required String brandName,
      required String subText}) {
    return Column(
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.asset(
                imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.1),
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      brandName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    subText,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCuratedItem({
    required String imageUrl,
    required String brand,
    required String title,
    required String price,
    String? oldPrice,
  }) {
    return SizedBox(
      width: 288,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 3 / 4,
                child: Container(
                  color: Colors.white,
                  child: Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 16,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_border,
                      size: 20, color: Colors.black87),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            brand.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: Colors.grey,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00009C),
                ),
              ),
              if (oldPrice != null) ...[
                const SizedBox(width: 8),
                Text(
                  oldPrice,
                  style: TextStyle(
                    fontSize: 12,
                    decoration: TextDecoration.lineThrough,
                    color: Colors.grey[400],
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNewArrivalItem({
    required String imageUrl,
    required String brand,
    required String title,
    required String price,
    bool isNew = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 4 / 5,
              child: Container(
                color: const Color(0xFFF1F5F9),
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (isNew)
              Positioned(
                top: 4,
                left: 4,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  color: Colors.black,
                  child: const Text(
                    'NEW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 7,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          brand.toUpperCase(),
          style: const TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          title,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          price,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Color(0xFF00009C),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
