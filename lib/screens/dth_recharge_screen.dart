import 'package:flutter/material.dart';

class DthRechargeScreen extends StatefulWidget {
  const DthRechargeScreen({super.key});

  @override
  State<DthRechargeScreen> createState() => _DthRechargeScreenState();
}

class _DthRechargeScreenState extends State<DthRechargeScreen> {
  String selectedOperator = 'Airtel TV';

  final List<Map<String, String>> operators = [
    {
      'name': 'Tata Play',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuABB_8kIO-qFMpmovuDyLkTkfh7kOylYW2SE_vlmIS3mjTjJxj1FmIvcNXS0rx7srrxbVIYMO4wMUFpYzl86QOc0No4wIw6P6J8gdY7BXBR011nxeknrgjjsoOcZWTHyaAODMHkAhuOvH-garL0M8c0QyF9W0dITMN6rJcxHbhRXuvYz2lJprRNYDrh6i-FeQ5Sx8apOMKyJGrhbb0FNahsjJNK0OeT3qVoxPshvgQA16VvoL_atKNoKVVZeamLnyNETeTuDx1nJgs'
    },
    {
      'name': 'Airtel TV',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBDWhqoikFiNXsaYhTFJsKzxBgyv-T8GpgQONAwCEimUsbMJl4La4X-549uNbCCN91cZ0hZD8bdok6qs-jfMIIWOekuYZZrpJWxCQ3mbltDx5u9Z7RKYUj7qa8dW5AEVuxlp3S_TZACDPt4-aT6hyqEnOcjAVvidtEXZ14J-VzPMtTknuYURZFYf6kUIVEvnA9VSlLLhxS0o9Xe8lJPGGyIv2I2ajM7UH6k6oB5jCHiHNVt-iK5KLFuJjsQQfwdkJto5YeRJaRfzdk'
    },
    {
      'name': 'Dish TV',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDmOhbmUiAWEtwUK8X5SzHh4k6z1uQC27uNJV6NW1vGm5mxPIKddIKSw6hEYdSrhxFe8u6tab4xqiP85rfI9H1CzikB3CMyqo3HX9NczD8nxDkP_0siArgCW6HXJ_RBnbyrtwWZY6-O8tKcpLismIQnS7yJ61wU-640CmkilajuLYvopBQjevUF8DWpPtiqtj5SQ30jGHbTtgSCr8P13r7Cm7AGNvOfC4M6unnK0kcnFtuvgYtaKhJKNRAwCIJ3XCVAQ_hgKXFJqBg'
    },
    {
      'name': 'Sun Direct',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuB9jJc-YKA4NJsbMH-gZR90OEpFmJKpS3jIC8qfoYmTc8bNVmt6A81E05auJ715eqfpiqfLau3-dfX6OWY3u-C2fucfWGmdlqkUUuuowejKh6KZhFmuw7MCPXBlBPWGFlxZjwmBPGhMYcVPPRFFwPAgxAtWswYvFOGHvb6QCojw_n2tBIFedM7E5Z1VMdbJxcq4Fec0uKM6kV4YjNq53dyJH26YLXd4MQ33hepUnkQb51jR3TOD0hn4CmfvYacztILcg_Vj0ceey_s'
    },
    {
      'name': 'd2h',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDYxwbjh4357ew5j9botMZM71aRaQd_0q7zqoWkeymyayd0VMFik_w51vNke2xesrMNcmYK-gEpQCmPrTM_TAeRSYf7GL9j20DKeZWMWOnjP3dkbav89z1gVZRR7rmQoUD-qrARHJVDK9agviSHjII8_sDaDBDNAOKg0yg2zdQDjmfFy9GSIwm0tcbDOHvlXMk219thiCGoaldkfAvW0NwpuDc3gpwBBLf_lX67sdnLdja7P9pyKtihm8ZQwA1forDG7m8erM0DqLQ'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00009C),
        elevation: 4,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DTH Recharge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'FZPAY | Secure Payments',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOperatorSelection(),
                _buildSubscriberDetails(),
                _buildRecommendedPlans(),
                _buildSecureFooter(),
              ],
            ),
          ),
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00009C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Proceed to Pay',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorSelection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'SELECT OPERATOR',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                  letterSpacing: 1,
                ),
              ),
              Text(
                'Step 1 of 3',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF00009C),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: operators.length + 1,
            itemBuilder: (context, index) {
              if (index < operators.length) {
                final op = operators[index];
                bool isSelected = selectedOperator == op['name'];
                return _buildOperatorItem(op['name']!, op['logo']!, isSelected);
              } else {
                return _buildOtherItem();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorItem(String name, String logo, bool isSelected) {
    return GestureDetector(
      onTap: () => setState(() => selectedOperator = name),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF00009C).withOpacity(0.4) : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF00009C).withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey[100]!),
              ),
              padding: const EdgeInsets.all(8),
              child: Image.network(
                logo,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isSelected ? const Color(0xFF00009C) : const Color(0xFF334155),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtherItem() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.grid_view, color: Colors.grey[500]),
          ),
          const SizedBox(height: 8),
          Text(
            'All Others',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFF334155),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriberDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subscriber Details',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Subscriber ID / Mobile Number',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 56,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.person_search, color: Colors.grey[400], size: 20),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Enter 10 or 11 digit ID',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Icon(Icons.contact_page, color: const Color(0xFF00009C), size: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedPlans() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recommended Plans',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Row(
                  children: [
                    Text(
                      'BROWSE ALL',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF00009C),
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 16, color: Color(0xFF00009C)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildPlanCard(
            price: '349',
            period: '1 Month',
            tag: 'POPULAR',
            description: 'Value Lite Pack: Includes 45 HD Channels + 100 SD Channels. Perfect for families.',
            details: ['30 Days', '145 Channels'],
            isPrimary: true,
          ),
          const SizedBox(height: 12),
          _buildPlanCard(
            price: '999',
            period: '3 Months',
            description: 'Sports Plus Pack: Star Sports, Sony Sports, and 200+ Entertainment channels.',
            details: ['90 Days', '200+ Channels'],
          ),
          const SizedBox(height: 12),
          _buildPlanCard(
            price: '3,450',
            period: '1 Year',
            description: 'Annual Savings Pack: Get 2 months free with full channel access.',
            details: ['365 Days', 'Save ₹600'],
            detailIcon: Icons.savings,
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String price,
    required String period,
    String? tag,
    required String description,
    required List<String> details,
    bool isPrimary = false,
    IconData? detailIcon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (tag != null)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00009C).withOpacity(0.1),
                  borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(12)),
                ),
                child: Text(
                  tag,
                  style: TextStyle(
                    color: const Color(0xFF00009C),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '₹$price',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '/ $period',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.only(top: 12),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: Colors.grey[100]!)),
                  ),
                  child: Row(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.schedule, size: 14, color: Colors.grey[400]),
                          const SizedBox(width: 4),
                          Text(
                            details[0],
                            style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      Row(
                        children: [
                          Icon(detailIcon ?? Icons.tv, size: 14, color: Colors.grey[400]),
                          const SizedBox(width: 4),
                          Text(
                            details[1],
                            style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isPrimary ? const Color(0xFF00009C) : const Color(0xFFF8FAFC),
                      foregroundColor: isPrimary ? Colors.white : const Color(0xFF00009C),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: isPrimary ? BorderSide.none : BorderSide(color: Colors.grey[200]!),
                      ),
                    ),
                    child: Text(
                      'Select Plan',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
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

  Widget _buildSecureFooter() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 14, color: Colors.grey[400]),
            const SizedBox(width: 8),
            Text(
              'All transactions are 100% secure and encrypted.',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
