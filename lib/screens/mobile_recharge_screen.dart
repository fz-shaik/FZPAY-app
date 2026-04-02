import 'package:flutter/material.dart';

class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final TextEditingController _numberController = TextEditingController();
  String selectedTab = 'Recommended';

  final List<String> tabs = [
    'Recommended',
    'Truly Unlimited',
    'Data Add-on',
    'Entertainment'
  ];

  final List<Map<String, dynamic>> operators = [
    {
      'name': 'Airtel',
      'logo': 'assets/images/airtel_logo.png',
      'color': const Color(0xFFE32118),
    },
    {
      'name': 'Jio',
      'logo': 'assets/images/jio_logo.png',
      'color': const Color(0xFF00529B),
    },
    {
      'name': 'Vi',
      'logo': 'assets/images/vi_logo.png',
      'color': const Color(0xFFE32118),
    },
    {
      'name': 'BSNL',
      'logo': 'assets/images/bsnl_logo.jpg',
      'color': const Color(0xFF004B99),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF00009C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Mobile Recharge',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Row(
            children: [
              Text(
                'FZPAY',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.bolt, color: Colors.white, size: 16),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _buildInputSection(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildOperatorSelection(),
                  _buildTabNavigation(),
                  _buildPlanList(),
                  _buildFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Container(
      color: const Color(0xFF00009C),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ENTER MOBILE NUMBER',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _numberController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              decoration: InputDecoration(
                hintText: '98765 43210',
                hintStyle: TextStyle(color: Colors.grey[400]),
                prefixIcon: const Icon(Icons.phone_iphone, color: Color(0xFF00009C)),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.contacts, color: Color(0xFF00009C)),
                  onPressed: () {},
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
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
                'Select Operator',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00009C).withOpacity(0.05),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'DETECTED: AIRTEL',
                  style: TextStyle(
                    color: Color(0xFF00009C),
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: operators.map((op) => _buildOperatorItem(op)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorItem(Map<String, dynamic> op) {
    bool isSelected = op['name'] == 'Airtel';
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? Border.all(color: op['color'], width: 2)
                  : Border.all(color: Colors.grey[200]!, width: 1),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: op['color'].withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : null,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                op['logo'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.business, color: Colors.grey),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            op['name'],
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? op['color'] : Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey[100]!),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: tabs.map((tab) {
            bool isSelected = tab == selectedTab;
            return InkWell(
              onTap: () => setState(() => selectedTab = tab),
              child: Container(
                padding: const EdgeInsets.fromLTRB(0, 16, 24, 12),
                decoration: BoxDecoration(
                  border: isSelected
                      ? const Border(
                          bottom: BorderSide(color: Color(0xFF00009C), width: 2),
                        )
                      : null,
                ),
                child: Text(
                  tab,
                  style: TextStyle(
                    color: isSelected ? const Color(0xFF00009C) : Colors.grey[500],
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPlanList() {
    return Container(
      color: Colors.grey[50],
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildPlanCard(
            price: '299',
            description: 'PER 28 DAYS',
            data: '1.5 GB/Day',
            validity: '28 Days',
            voice: 'Unlimited',
            tag: 'BEST SELLER',
            tagColor: Colors.orange,
            offer: 'Disney+ Hotstar for 3 months',
          ),
          const SizedBox(height: 16),
          _buildPlanCard(
            price: '719',
            description: 'QUARTERLY PACK',
            data: '2 GB/Day',
            validity: '84 Days',
            voice: 'Unlimited',
            tag: 'RECOMMENDED',
            tagColor: const Color(0xFF00009C),
            offer: 'Unlimited 5G Data Included',
          ),
          const SizedBox(height: 16),
          _buildPlanCard(
            price: '179',
            description: 'VALUE PACK',
            data: '2 GB Total',
            validity: '28 Days',
            voice: 'Unlimited',
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String price,
    required String description,
    required String data,
    required String validity,
    required String voice,
    String? tag,
    Color? tagColor,
    String? offer,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!.withOpacity(0.6)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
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
                  color: tagColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                  ),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '₹$price',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF0F172A),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[400],
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00009C),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                        shadowColor: const Color(0xFF00009C).withOpacity(0.3),
                      ),
                      child: const Text(
                        'Select',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Divider(color: Colors.grey[100]),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildPlanDetail('DATA', data),
                    Container(
                      height: 30,
                      width: 1,
                      color: Colors.grey[100],
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    _buildPlanDetail('VALIDITY', validity),
                    const Spacer(),
                    _buildPlanDetail('VOICE', voice, alignEnd: true),
                  ],
                ),
                const SizedBox(height: 16),
                if (offer != null) ...[
                  Divider(color: Colors.grey[100]),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.verified, color: Colors.blue, size: 16),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          offer,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[500],
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: Colors.grey[300], size: 18),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanDetail(String label, String value, {bool alignEnd = false}) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w900,
            color: Colors.grey[400],
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E293B),
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user, color: Colors.green, size: 20),
              const SizedBox(width: 8),
              const Text(
                '100% SECURE TRANSACTIONS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF334155),
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDXceHWpqDVYvndCuf4KiLMZQ80_rCY6f1gCf1c55307rR1HZ55MTF6k-Ad33Nf3MQsa4XWHsvpZQAP7HX10Q9Lz5cKzK5Ff3MRBGXaOi0Qe0R1d4KIKy7yoMZnnaH4anQP95v-ShgLjcAr6ThY25ioKjgWjgkryaG4-l9JfXQ8GUQSlFoECHOSiaRjm12VR1Xkaxy0lxoKwOXzGpR8INZjpr_w1mF2gswkv393u6CTMMLKeO-s0qrkOu0zPkUJ0wlILM3XV47o1qM',
                height: 16,
                opacity: const AlwaysStoppedAnimation(0.5),
              ),
              const SizedBox(width: 20),
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCsGXFFz-36dB7srdTofvzFdGoTrV87qYfxTAj8OkA0TQOJnvyuPOvLYp0LaHuypfg8ZSeDbaHbaKIPfy9UIldBoGFxLelJpXPty9CxqJc6ezZC_pRJwNn7qyMzvtGUC6M-Vhvt2UerYfLrEeAJsWDenVkTyckiAzInqjWHyyZsU7mCd3GPVnsVu8eYsbHQ1jecUbxqCfk-pS08HBX-ksZhhcCKUNa_FH0gnjqS2VwW3zZ_Ojrr64PDpeiu9dIgo6ou2LsYmLldpco',
                height: 12,
                opacity: const AlwaysStoppedAnimation(0.5),
              ),
              const SizedBox(width: 20),
              Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuC6IFMpktu7x0cTfpz5yFVmYEFo3rmAnbBw88Id_GQ2cfBhF7eBl7P9e9qTqprbQCLg6WFVioZJZheecDYYRnWJ0yvbhaxx7aLYrPX78BFDxQHTl6aWHnMXODucx4h7yv_Me_bD9Si_8Cc51Cgn30yj61CkzjNJATVw0YfQ1RNEtPJvCfAZuocAqOmPLep4aCn91uEgEci8I_f7WbJiDmrxhWrC6uDo8fq0F5ZnRyXbTmnjEyMJdaZ2fPqZaqyOVN0w5W0yLB7H5I4',
                height: 20,
                opacity: const AlwaysStoppedAnimation(0.5),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            '© 2024 FZPAY FINANCIAL SERVICES\nAll recharges are processed instantly by carrier gateways.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
