import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CarBookingScreen extends StatefulWidget {
  const CarBookingScreen({super.key});

  @override
  State<CarBookingScreen> createState() => _CarBookingScreenState();
}

class _CarBookingScreenState extends State<CarBookingScreen> {
  int _selectedServiceIndex = 0; // 0: Local, 1: Intercity, 2: Airport

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = const Color(0xFF00009c);
    final Color bgColor = isDark
        ? const Color(0xFF16141e)
        : const Color(0xFFf6f6f8);
    final Color cardColor = isDark ? const Color(0xFF1c1b22) : Colors.white;
    final Color textColor = isDark ? Colors.white : const Color(0xFF0f172a);
    final Color subTextColor = isDark
        ? const Color(0xFF94a3b8)
        : const Color(0xFF64748b);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: primaryColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Car Booking',
          style: GoogleFonts.inter(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Hero Section
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8,
                  ),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/car.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [Colors.black54, Colors.transparent],
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Where to next?',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Safe and reliable rides at your doorstep',
                            style: GoogleFonts.inter(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Service Tabs
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: isDark
                              ? const Color(0xFF1e293b)
                              : const Color(0xFFe2e8f0),
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        _buildServiceTab(
                          0,
                          'Local',
                          Icons.directions_car,
                          primaryColor,
                        ),
                        _buildServiceTab(
                          1,
                          'Intercity',
                          Icons.map,
                          primaryColor,
                        ),
                        _buildServiceTab(
                          2,
                          'Airport',
                          Icons.flight_takeoff,
                          primaryColor,
                        ),
                      ],
                    ),
                  ),
                ),

                // Booking Inputs
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildInputGroup(
                        'Pickup Location',
                        '123 Business Bay, Dubai',
                        Icons.my_location,
                        primaryColor,
                        cardColor,
                      ),
                      const SizedBox(height: 16),
                      _buildInputGroup(
                        'Drop-off Location',
                        'Where to?',
                        Icons.location_on,
                        const Color(0xFFf43f5e),
                        cardColor,
                      ),
                      const SizedBox(height: 16),
                      _buildInputGroup(
                        'Schedule',
                        'Now, 10:30 AM',
                        Icons.calendar_today,
                        const Color(0xFF64748b),
                        cardColor,
                      ),
                    ],
                  ),
                ),

                // Car Categories
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Choose a ride',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildCategoryCard(
                        'Mini',
                        'AED 24.50',
                        '4 • 3 min away',
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCPXy3RoxyVuBoj0bM9tU5lqR29vTmhIGT5mq21mPNbEkL_YSWQlpBPf0VtpATTC_fH5ek0QYRLkoFrHMzVSLoZWcCjnPDJ905oG-JDwFC2FG1t5ZDBLrlx5yQ8ZNnXOr18zi7t2zr02lXQNm-eXaykUyfnrxqUBUFW4Ho1FBqO3c3I29CBpBuGx-GckEow7D7JfkIcOK3XETb5sMk3BTGT7X9M5yJn9Z47nAdtwtZzG26sHkFKvshQm3kpB70AXdFZx5_CR2ae9P4",
                        true,
                        primaryColor,
                        cardColor,
                      ),
                      const SizedBox(height: 12),
                      _buildCategoryCard(
                        'Sedan',
                        'AED 32.00',
                        '4 • 5 min away',
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuDcxO9cRIX6kKE4cMDd02GE7y2RSGC3hLxvp9_T-DEiNKkjO2EuI_KREw5aNpbAoIKF2rsQCS13dzizYB35aKpdYqKLmPjlG9A0Kcn4Gajk3HbTRrkagZgh8F8aSe6sTPDWbx9oXGpv9CRo4XInucJA_CCLj-mTTW13M2ZrS3aHFay3BxvY7tYUn-qatr8Gv5S8fUzAgLVTR5IjQf4luOtGJJIbTuvYsO1OPl313OpRRfOS9-3Q-BybvhhUoNQ2_xvagQOgTFMZjNo",
                        false,
                        primaryColor,
                        cardColor,
                      ),
                      const SizedBox(height: 12),
                      _buildCategoryCard(
                        'SUV',
                        'AED 45.00',
                        '6 • 8 min away',
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuCgpcgrYf49BxieDJnhmpXqk6mpsAuJKA0Rln804I8TybgnLoqVuIqrjPO4F8uK0tPxdYAviNb1Vv0ssWduFrpyOl_-qSLfksBpXSYKFwqbziuqhDkkVhzmGXrXAAFFPliIe5A_dVBZ5LAxhiKbKeZvjsy4YAmWfyp8J36kk8lyS0GqfIRRLK5DSoG64f6A2CVCPUpSXPYiXjuJbAhWLMEbjv9o2W1Kfya8F0tIW9jCY6Mh03I-rCV7YgVaP1mUDJLHjqxmDwfgIgE",
                        false,
                        primaryColor,
                        cardColor,
                      ),
                    ],
                  ),
                ),

                // Book Now Footer
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    border: Border(
                      top: BorderSide(
                        color: isDark
                            ? const Color(0xFF1e293b)
                            : const Color(0xFFe2e8f0),
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: primaryColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                                child: Icon(
                                  Icons.payments,
                                  color: primaryColor,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'FZPAY Wallet',
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.chevron_right,
                            color: Color(0xFF64748b),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            'Book Now',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildServiceTab(
    int index,
    String label,
    IconData icon,
    Color primaryColor,
  ) {
    bool isSelected = _selectedServiceIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedServiceIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? primaryColor : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? primaryColor : const Color(0xFF64748b),
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: GoogleFonts.inter(
                  color: isSelected ? primaryColor : const Color(0xFF64748b),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputGroup(
    String label,
    String value,
    IconData icon,
    Color iconColor,
    Color cardColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF64748b),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFe2e8f0)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: iconColor, size: 20),
              const SizedBox(width: 12),
              Text(
                value,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryCard(
    String title,
    String price,
    String details,
    String imageUrl,
    bool isSelected,
    Color primaryColor,
    Color cardColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? primaryColor : const Color(0xFFe2e8f0),
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      price,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.person,
                      size: 14,
                      color: Color(0xFF64748b),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      details,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF64748b),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
