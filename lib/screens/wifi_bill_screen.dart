import 'package:flutter/material.dart';

class WifiBillScreen extends StatefulWidget {
  const WifiBillScreen({super.key});

  @override
  State<WifiBillScreen> createState() => _WifiBillScreenState();
}

class _WifiBillScreenState extends State<WifiBillScreen> {
  String selectedOperator = 'Airtel Broadband';

  final List<Map<String, String>> operators = [
    {
      'name': 'Airtel',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBkQkmbGXrZT4_aWOAyttg_YxCfWKMJsA36dHpH48V0Af-6zofgeciIpu_XwJBGQqkF8JvRQ-2cUszpvMw7kw5QNuEZhXF0sV-qdi2lD1YPBXnTyYjDeWxydcxLgLCHFkI8Z_x7KZQvma_1oEDeiQvu5paG-T-k-H9-5nhVT899PZ1S69mME-tzGsjlfQzEWPiaDkm-oVMmcNq-9eD-mibNBMzlXLDGQRBBanZ2sS7whB3jMZwY8BwfQAS5ZyKDyLjKjlmZ9s6eAL0',
      'color': '#E11D48'
    },
    {
      'name': 'JioFiber',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCyXgYXbTkcqu8UlBiGJGCbr25ms5Gat00-3HP3n2-u1p5nS1jS9BBZGrX5KwhAzdZ5QhDiEL_xESPvi35aWoh01UTnCGMnu9_UILwe4rC9p-gaZBurqGI2UsfgB8bqTG7FlvzoI9qPFNxYwuG_DvhuXkDs7jelS86sO2kKzlLpgBIbtyELdjK_GVaSrRFaQMuZh7YwteQKQSnP7fCDplLcu9UutT9etIUjNfBDFbcBr6ghuW8hgYNOKpbTok308JexKsDaxDAbhFY',
      'color': '#1D4ED8'
    },
    {
      'name': 'ACT',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDybX5MY0sltQX2eX1r6bXjbPjmwqTWa3Darmh449-XguM9mYFF0fyeies_c9_6U9LmR7C1gepzaLqGtjPPIJ_t1UKY1k_UkfDqg9uoRq_dJ5dQ_SoQIMTtkzAWX_79E5i9XCqYgxdz39PkH9Sx_qeKPXlEz19PehsB9rcYMlr7F6OrTRuw8Lx96lB6NKhIMb8-65H0DIJ69ZUk4nueFBnfW4R4I1wvgwUoDSgRD3ziZd5D3DMm_Qxz4rVJluXkXnLYWT1Z-m6egbg',
      'color': '#EA580C'
    },
    {
      'name': 'BSNL',
      'logo': 'https://lh3.googleusercontent.com/aida-public/AB6AXuASAn4dLnYUEKYahdk9mMric0M2Nn0-7nOPyKpwmr372xVJO9U__qtGVrcpOthEr-F4WPUpnFb1o_zhuKvm9UT47OpKFIAh-BNyIBMxF94hJ2o61_hiBolYKohwi7MQcL2RYocU8H0fg-XPIK4JzYQdhcZ8ZrGeUZ8rCNRBfy2tfxyLaaGflJsOWmFOlr6d3JGlqYaVCrqOl9NXc79F2FERQsgjJaWP5DHVcQ6P2tj6MZ6QcqFnmbZ1AfiqIhcZzwf-XxKnFM9WEcA',
      'color': '#3B82F6'
    },
  ];

  final List<Map<String, String>> trendingWiFi = [
    {
      'title': '1 Gbps Fiber Connection',
      'subtitle': 'Upgrade for seamless 4K streaming',
      'image': 'assets/images/wifi_offer_1.jpg',
      'isAsset': 'true'
    },
    {
      'title': 'Netflix + Hotstar Bundle',
      'subtitle': 'Free with select WiFi plans',
      'image': 'assets/images/wifi_2.jpg',
      'isAsset': 'true'
    },
    {
      'title': 'Turbo Speed Boost',
      'subtitle': 'Add 100Mbps to your existing plan',
      'image': 'assets/images/wifi_offer_2.jpg',
      'isAsset': 'true'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF00009C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Broadband / Landline',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTrendingSection(),
            _buildPopularOperatorsSection(),
            _buildBillingForm(),
            _buildRecentPaymentsSection(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Text(
            'Trending WiFi Streams',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: trendingWiFi.length,
            itemBuilder: (context, index) {
              final item = trendingWiFi[index];
              return Container(
                width: MediaQuery.of(context).size.width * 0.8,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: item['isAsset'] == 'true'
                        ? AssetImage(item['image']!) as ImageProvider
                        : NetworkImage(item['image']!),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.8),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item['subtitle']!,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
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
    );
  }

  Widget _buildPopularOperatorsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Popular Operators',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0F172A),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF00009C),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: operators.map((op) {
              return Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Color(int.parse(op['color']!.replaceFirst('#', '0xFF'))),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Image.network(
                      op['logo']!,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    op['name']!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildBillingForm() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Enter Billing Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          _buildFieldLabel('Select Operator'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedOperator,
                isExpanded: true,
                icon: const Icon(Icons.expand_more),
                items: [
                  'Airtel Broadband',
                  'JioFiber',
                  'ACT Fibernet',
                  'BSNL Broadband'
                ].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() => selectedOperator = newValue!);
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildFieldLabel('Subscriber ID / Fixed Line Number'),
          TextField(
            decoration: InputDecoration(
              hintText: 'e.g. 0112345678',
              hintStyle: TextStyle(color: Colors.grey[400]),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Please enter your 10 digit ID with area code',
            style: TextStyle(fontSize: 11, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          SizedBox(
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
                elevation: 4,
              ),
              child: Text(
                'Fetch Bill',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFF64748B),
        ),
      ),
    );
  }

  Widget _buildRecentPaymentsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Text(
            'Recent Payments',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00009C).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.wifi, color: Color(0xFF00009C)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Airtel Broadband',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        'ID: 1029384756 • Paid on 12 Oct',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      '₹999',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'REPAY',
                        style: TextStyle(
                          color: Color(0xFF00009C),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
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
    );
  }
}
