import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FlightBookingScreen extends StatefulWidget {
  const FlightBookingScreen({super.key});

  @override
  State<FlightBookingScreen> createState() => _FlightBookingScreenState();
}

class _FlightBookingScreenState extends State<FlightBookingScreen> {
  int _selectedTripType = 0; // 0: One Way, 1: Round Trip, 2: Multi-city

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color primaryColor = const Color(0xFF00009c);
    final Color bgColor = isDark
        ? const Color(0xFF16141e)
        : const Color(0xFFf6f6f8);
    final Color cardColor = isDark ? const Color(0xFF1e1b2e) : Colors.white;
    final Color textColor = isDark ? Colors.white : Colors.black;
    final Color subTextColor = isDark ? Colors.grey[400]! : Colors.grey[600]!;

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
          'Book Flights',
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Section
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/flights.jpg'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.6),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Where to next?',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Explore 500+ destinations with FZPAY',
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

                // Search Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Trip Type Tabs
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isDark ? Colors.black26 : Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              _buildTab(0, 'One Way', primaryColor),
                              _buildTab(1, 'Round Trip', primaryColor),
                              _buildTab(2, 'Multi-city', primaryColor),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Locations
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputBox(
                                label: 'FROM',
                                value: 'Dubai (DXB)',
                                icon: Icons.flight_takeoff,
                                primaryColor: primaryColor,
                                isDark: isDark,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildInputBox(
                                label: 'TO',
                                value: 'London (LHR)',
                                icon: Icons.flight_land,
                                primaryColor: primaryColor,
                                isDark: isDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Date and Travelers
                        Row(
                          children: [
                            Expanded(
                              child: _buildInputBox(
                                label: 'DEPARTURE',
                                value: '24 Oct, 2024',
                                icon: Icons.calendar_today,
                                primaryColor: primaryColor,
                                isDark: isDark,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildInputBox(
                                label: 'TRAVELERS',
                                value: '1 Adult, Economy',
                                icon: Icons.person_outline,
                                primaryColor: primaryColor,
                                isDark: isDark,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Search Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.search),
                            label: Text(
                              'Search Flights',
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Available Flights
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Available Flights',
                        style: GoogleFonts.inter(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'View All',
                          style: GoogleFonts.inter(
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Flight Cards
                _buildFlightCard(
                  airline: 'Emirates',
                  airlineCode: 'EK-524',
                  classType: 'Economy',
                  price: '₹54,200',
                  departureTime: '14:20',
                  departureCode: 'DXB',
                  arrivalTime: '18:35',
                  arrivalCode: 'LHR',
                  duration: '7h 45m',
                  stops: 'Non-stop',
                  image:
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuCeePxGT40l14IhdseQ2J9BT8_nuydWE9Q5VB63pXDLfe3MvNo3JUk5NssUJDRw5Gxb6E3eOa-b_U3S0O1tLWySimg1lx_jP05PN3REiS2RfKziS6tkA4RjTBTnhKnf2e1IGt8CrXKdg_av-4CefbHg5jH6uHuJBAJq96mSgPefzL3mCNdjfQcVDsF7ZGBF_0ySPpcJpXkWmhn6ce8gHuClrnybIgWP3wrh1cUmh8fsUUgUYwivH78mDIV8a-asQSPDXXayYa5XC60",
                  textColor: textColor,
                  subTextColor: subTextColor,
                  primaryColor: primaryColor,
                  cardColor: cardColor,
                ),
                _buildFlightCard(
                  airline: 'IndiGo',
                  airlineCode: '6E-102',
                  classType: 'Economy',
                  price: '₹12,450',
                  departureTime: '06:00',
                  departureCode: 'DEL',
                  arrivalTime: '08:15',
                  arrivalCode: 'BOM',
                  duration: '2h 15m',
                  stops: 'Non-stop',
                  image:
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuBKzpc2gu9iQmGAKkM5kMi3VeX7JjgM8n2vxOE2-zskWNJ0HvM8b18Fd0C0IVv4wP_TlTUaiEd6HfNNVs6H6pnDpSAYfQqMPzISnIQqgSE6a8hoSE_P-onS_vAQHcKqlh1f1X7xpxkzQ3HTvVP7xgWDWnkZNM7g53coYyqisS30r79Sl1bFDLLJ82FAk9O94biaoSQtXYD63rWCJNDHqA2EFg2xfmup7jqhEoLlzuI6E70rkrxtXprdoQgKxx_dKy0sThde9eKIkic",
                  textColor: textColor,
                  subTextColor: subTextColor,
                  primaryColor: primaryColor,
                  cardColor: cardColor,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(int index, String title, Color primaryColor) {
    bool isSelected = _selectedTripType == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTripType = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: isSelected ? Colors.white : Colors.grey[600],
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputBox({
    required String label,
    required String value,
    required IconData icon,
    required Color primaryColor,
    required bool isDark,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? Colors.black12 : Colors.grey[50],
            border: Border.all(
              color: isDark ? Colors.white10 : Colors.grey[300]!,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: primaryColor),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  value,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFlightCard({
    required String airline,
    required String airlineCode,
    required String classType,
    required String price,
    required String departureTime,
    required String departureCode,
    required String arrivalTime,
    required String arrivalCode,
    required String duration,
    required String stops,
    required String image,
    required Color textColor,
    required Color subTextColor,
    required Color primaryColor,
    required Color cardColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.black.withOpacity(0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          airline.substring(0, 1),
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          airline,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          '$airlineCode • $classType',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: subTextColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      price,
                      style: GoogleFonts.inter(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      'PER PERSON',
                      style: GoogleFonts.inter(
                        fontSize: 9,
                        color: subTextColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      departureTime,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      departureCode,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: subTextColor,
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        duration,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: subTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Divider(color: Colors.grey[300]),
                          Icon(Icons.flight, color: primaryColor, size: 16),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        stops,
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: const Color(0xFF10b981),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      arrivalTime,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      arrivalCode,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: subTextColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
