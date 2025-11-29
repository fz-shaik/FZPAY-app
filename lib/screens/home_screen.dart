import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/image_cache_service.dart';
import 'bank_selection_screen.dart';
import 'send_money_screen_basic.dart'; // Correct import for SendMoneyScreen
import 'bank_transfer_screen.dart';
import 'self_account_screen.dart';
import 'check_balance_screen.dart';
import 'mobile_recharge_new_screen.dart';
import 'bills_screen.dart';
import 'profile_screen.dart';
import 'user_profile_screen.dart';
import 'transaction_history_screen.dart';
import 'qr_scanner_screen.dart';
import 'current_bill_screen.dart';
import 'rent_payment_screen.dart';
import 'dth_payment_screen.dart';
import 'wifi_bill_screen.dart';
import 'travel_booking_screen.dart';
import 'amazon_screen.dart';
import 'peter_england_screen.dart';
import 'reliance_fresh_screen.dart';
import 'flipkart_screen.dart';
import 'myntra_screen.dart';
import 'zomato_screen.dart';
import 'about_page.dart'; // Import about page
import 'settings_screen.dart'; // Import settings screen
import 'notifications_screen.dart'; // Import notifications screen

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userPhone;
  
  const HomeScreen({super.key, this.userName = 'User', this.userPhone = '+91 9876543210'});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      
      // Scanner (rewards section)
      if (index == 1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const QrScannerScreen()),
        );
      }
      
      // History (notifications section)
      if (index == 2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TransactionHistoryScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FZ PAY'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BankSelectionScreen(
                  userName: widget.userName,
                  userPhone: widget.userPhone,
                ),
              ),
            );
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            onSelected: (String result) {
              switch (result) {
                case 'settings':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                  break;
                case 'about':
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutPage()),
                  );
                  break;
                case 'help':
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Help section coming soon')),
                  );
                  break;
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'settings',
                child: ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Settings'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'about',
                child: ListTile(
                  leading: Icon(Icons.info),
                  title: Text('About'),
                ),
              ),
              const PopupMenuItem<String>(
                value: 'help',
                child: ListTile(
                  leading: Icon(Icons.help),
                  title: Text('Help & Support'),
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const UserProfileScreen(), // Navigate to enhanced profile screen
                ),
              );
            },
          ),
          // Firebase test button removed
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Check if we're on a large screen (laptop/tablet mode)
          bool isLargeScreen = constraints.maxWidth > 600;
          bool isMobile = constraints.maxWidth < 500;
          bool isVerySmallScreen = constraints.maxWidth < 350;
          
          return Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  // Banner Image
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isLargeScreen = constraints.maxWidth > 600;
                      
                      return Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 0), // Remove vertical margin to eliminate gap
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(0),
                          child: ImageCacheService.getCachedImage(
                            imageUrl: 'https://static.mygov.in/media/blog/2021/07/banner-scaled.jpg', // Use original high-res image
                            fit: BoxFit.cover,
                            height: isLargeScreen ? 200 : isMobile ? 160 : 150, // Increase height for better quality
                            width: double.infinity,
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 20), // Add some space after the banner
                  
                  // TO Section - With professional tag styling
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: isLargeScreen ? 20 : isMobile ? 10 : 15, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isLargeScreen ? 20 : isVerySmallScreen ? 8 : isMobile ? 10 : 12, 
                            vertical: isLargeScreen ? 12 : isVerySmallScreen ? 5 : isMobile ? 6 : 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(isLargeScreen ? 30 : isVerySmallScreen ? 15 : 20),
                            border: Border.all(
                              color: const Color(0xFF1E3A8A),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.send,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 22 : isVerySmallScreen ? 12 : isMobile ? 14 : 16,
                              ),
                              SizedBox(width: isLargeScreen ? 10 : isVerySmallScreen ? 3 : isMobile ? 4 : 6),
                              Text(
                                'TO',
                                style: TextStyle(
                                  fontSize: isLargeScreen ? 18 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E3A8A),
                                ),
                              ),
                              SizedBox(width: isLargeScreen ? 8 : isVerySmallScreen ? 2 : isMobile ? 3 : 4),
                              Icon(
                                Icons.arrow_forward,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 20 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // On very small screens, use a vertical layout
                              if (isVerySmallScreen && constraints.maxWidth < 300) {
                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          child: _buildSquareServiceButton(
                                            Icons.phone_iphone, 
                                            isLargeScreen ? 'MOBILE\nNUMBER' : 'MOBILE', 
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => const SendMoneyScreen(),
                                                ),
                                              );
                                            }, 
                                            const Color(0xFFE1BEE7)
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: _buildSquareServiceButton(
                                            Icons.account_balance, 
                                            isLargeScreen ? 'BANK\nACC' : 'BANK', 
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => const BankTransferScreen(),
                                                ),
                                              );
                                            }, 
                                            const Color(0xFFD1C4E9)
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          child: _buildSquareServiceButton(
                                            Icons.person, 
                                            isLargeScreen ? 'SELF\nACC' : 'SELF', 
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => const SelfAccountScreen(),
                                                ),
                                              );
                                            }, 
                                            const Color(0xFFC5CAE9)
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: _buildSquareServiceButton(
                                            Icons.account_balance_wallet, 
                                            isLargeScreen ? 'CHECK\nBALANCE' : 'BALANCE', 
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) => const CheckBalanceScreen(),
                                                ),
                                              );
                                            }, 
                                            const Color(0xFFBBDEFB)
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              } else {
                                // Original horizontal layout
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildSquareServiceButton(
                                      Icons.phone_iphone, 
                                      isLargeScreen ? 'MOBILE\nNUMBER' : isMobile ? 'MOBILE' : 'MOBILE', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const SendMoneyScreen(),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFE1BEE7)
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.account_balance, 
                                      isLargeScreen ? 'BANK\nACC' : isMobile ? 'BANK' : 'BANK', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const BankTransferScreen(),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFD1C4E9)
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.person, 
                                      isLargeScreen ? 'SELF\nACC' : isMobile ? 'SELF' : 'SELF', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const SelfAccountScreen(),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFC5CAE9)
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.account_balance_wallet, 
                                      isLargeScreen ? 'CHECK\nBALANCE' : isMobile ? 'BALANCE' : 'BALANCE', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const CheckBalanceScreen(),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFBBDEFB)
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Separator line
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20),
                    child: const Divider(
                      color: Color(0xFF1E3A8A),
                      thickness: 1,
                      height: 1,
                    ),
                  ),
                  
                  // Recharge & Bills Section - With professional tag styling
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isLargeScreen ? 20 : isVerySmallScreen ? 8 : isMobile ? 10 : 12, 
                            vertical: isLargeScreen ? 12 : isVerySmallScreen ? 5 : isMobile ? 6 : 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(isLargeScreen ? 30 : isVerySmallScreen ? 15 : 20),
                            border: Border.all(
                              color: const Color(0xFF1E3A8A),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.phone_android,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 22 : isVerySmallScreen ? 12 : isMobile ? 14 : 16,
                              ),
                              SizedBox(width: isLargeScreen ? 10 : isVerySmallScreen ? 3 : isMobile ? 4 : 6),
                              Text(
                                'RECHARGE & BILLS',
                                style: TextStyle(
                                  fontSize: isLargeScreen ? 18 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E3A8A),
                                ),
                              ),
                              SizedBox(width: isLargeScreen ? 8 : isVerySmallScreen ? 2 : isMobile ? 3 : 4),
                              Icon(
                                Icons.arrow_forward,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 20 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // Use the same layout for all screen sizes (mobile and PC)
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
                                      child: _buildSquareServiceButton(
                                        Icons.phone, 
                                        'PHONE\nRECHARGE', 
                                        () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const MobileRechargeNewScreen(),
                                            ),
                                          );
                                        }, 
                                        const Color(0xFFB2DFDB),
                                        isEnlarged: true, // Enlarged field
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
                                      child: _buildSquareServiceButton(
                                        Icons.flash_on, 
                                        'CURRENT\nBILL', 
                                        () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const CurrentBillScreen(),
                                            ),
                                          );
                                        }, 
                                        const Color(0xFFC8E6C9),
                                        isEnlarged: true, // Enlarged field
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
                                      child: _buildSquareServiceButton(
                                        Icons.home, 
                                        'RENT\nPAYMENT', 
                                        () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const RentPaymentScreen(),
                                            ),
                                          );
                                        }, 
                                        const Color(0xFFF0F4C3),
                                        isEnlarged: true, // Enlarged field
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
                                      child: _buildSquareServiceButton(
                                        Icons.tv, 
                                        'DISH', 
                                        () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const DthPaymentScreen(),
                                            ),
                                          );
                                        }, 
                                        const Color(0xFFFFECB3),
                                        isEnlarged: true, // Enlarged field
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 2),
                                      child: _buildSquareServiceButton(
                                        Icons.wifi, 
                                        'WIFI\nBILLS', 
                                        () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => const WifiBillScreen(),
                                            ),
                                          );
                                        }, 
                                        const Color(0xFFFFCCBC),
                                        isEnlarged: true, // Enlarged field
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Separator line
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20),
                    child: const Divider(
                      color: Color(0xFF1E3A8A),
                      thickness: 1,
                      height: 1,
                    ),
                  ),
                  
                  // Travel Booking Section - With professional tag styling
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: isLargeScreen ? 20 : isVerySmallScreen ? 8 : isMobile ? 10 : 12, 
                            vertical: isLargeScreen ? 12 : isVerySmallScreen ? 5 : isMobile ? 6 : 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(isLargeScreen ? 30 : isVerySmallScreen ? 15 : 20),
                            border: Border.all(
                              color: const Color(0xFF1E3A8A),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.airplanemode_active,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 22 : isVerySmallScreen ? 12 : isMobile ? 14 : 16,
                              ),
                              SizedBox(width: isLargeScreen ? 10 : isVerySmallScreen ? 3 : isMobile ? 4 : 6),
                              Text(
                                'TRAVEL BOOKING',
                                style: TextStyle(
                                  fontSize: isLargeScreen ? 18 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1E3A8A),
                                ),
                              ),
                              SizedBox(width: isLargeScreen ? 8 : isVerySmallScreen ? 2 : isMobile ? 3 : 4),
                              Icon(
                                Icons.arrow_forward,
                                color: const Color(0xFF1E3A8A),
                                size: isLargeScreen ? 20 : isVerySmallScreen ? 10 : isMobile ? 12 : 14,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              // On mobile screens, reduce item width to prevent overflow
                              if (isMobile) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: _buildSquareServiceButton(
                                          Icons.flight, 
                                          'FLIGHTS', 
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const TravelBookingScreen(travelType: 'Flights'),
                                              ),
                                            );
                                          }, 
                                          const Color(0xFFE1BEE7),
                                          isEnlarged: true, // Enlarged field
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: _buildSquareServiceButton(
                                          Icons.directions_bus, 
                                          'BUS', 
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const TravelBookingScreen(travelType: 'Bus'),
                                              ),
                                            );
                                          }, 
                                          const Color(0xFFD1C4E9),
                                          isEnlarged: true, // Enlarged field
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: _buildSquareServiceButton(
                                          Icons.train, 
                                          'TRAIN', 
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const TravelBookingScreen(travelType: 'Train'),
                                              ),
                                            );
                                          }, 
                                          const Color(0xFFC5CAE9),
                                          isEnlarged: true, // Enlarged field
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 2),
                                        child: _buildSquareServiceButton(
                                          Icons.directions_car, 
                                          'CARS', 
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => const TravelBookingScreen(travelType: 'Cars'),
                                              ),
                                            );
                                          }, 
                                          const Color(0xFFBBDEFB),
                                          isEnlarged: true, // Enlarged field
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              } else {
                                // Original horizontal layout with enlarged fields
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _buildSquareServiceButton(
                                      Icons.flight, 
                                      'FLIGHTS', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const TravelBookingScreen(travelType: 'Flights'),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFE1BEE7),
                                      isEnlarged: true, // Enlarged field
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.directions_bus, 
                                      'BUS', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const TravelBookingScreen(travelType: 'Bus'),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFD1C4E9),
                                      isEnlarged: true, // Enlarged field
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.train, 
                                      'TRAIN', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const TravelBookingScreen(travelType: 'Train'),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFC5CAE9),
                                      isEnlarged: true, // Enlarged field
                                    ),
                                    _buildSquareServiceButton(
                                      Icons.directions_car, 
                                      'CARS', 
                                      () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const TravelBookingScreen(travelType: 'Cars'),
                                          ),
                                        );
                                      }, 
                                      const Color(0xFFBBDEFB),
                                      isEnlarged: true, // Enlarged field
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Separator line
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20),
                    child: const Divider(
                      color: Color(0xFF1E3A8A),
                      thickness: 1,
                      height: 1,
                    ),
                  ),
                  
                  // Brand Vouchers Section - With professional tag styling
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: isMobile ? 10 : 20, vertical: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFF1E3A8A),
                              width: 2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.card_giftcard,
                                color: const Color(0xFF1E3A8A),
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'BRAND VOUCHERS',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1E3A8A),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward,
                                color: const Color(0xFF1E3A8A),
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              bool isLargeScreen = constraints.maxWidth > 600;
                              bool isMobile = constraints.maxWidth < 500;
                              bool isVerySmallScreen = constraints.maxWidth < 350;
                              
                              // On mobile screens, use 2 rows layout without scrolling
                              if (isMobile) {
                                return Column(
                                  children: [
                                    // First row of buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.shopping_cart, 
                                              'AMAZON', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const AmazonScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF146EB4), // Amazon brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://www.performics.com/in/wp-content/uploads/2023/06/amazon-3.jpg',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.checkroom, 
                                              'PETER', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const PeterEnglandScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF000000), // Peter England brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1c/Peter_England_logo.svg/1200px-Peter_England_logo.svg.png',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.store, 
                                              'RELIANCE', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const RelianceFreshScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFE4002B), // Reliance brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://knnindia.co.in/uploads/newsfiles/RelianceRetail-30-8-2022.jpg',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Names below first row
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: const [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'AMAZON',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'PETER',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'RELIANCE',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 15),
                                    // Second row of buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.shopping_bag, 
                                              'FLIPKART', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const FlipkartScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF2874F0), // Flipkart brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://i.pinimg.com/1200x/66/7c/ac/667cacace972342a23e0152a121ee3fd.jpg',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.checkroom, 
                                              'MYNTRA', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const MyntraScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFF33333), // Myntra brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://play-lh.googleusercontent.com/wpnNPYIrdHC3Q_bcFXGpwoMvFvvvQnZJHmFKzumq5ZTRZKIzfxURAUGOMqhPhVxnggY=w600-h300-pc0xffffff-pd',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.restaurant, 
                                              'ZOMATO', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const ZomatoScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFE23744), // Zomato brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://blog.ipleaders.in/wp-content/uploads/2021/08/zomato-infinity-dining-916x516-1.jpg',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Names below second row
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: const [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'FLIPKART',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'MYNTRA',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'ZOMATO',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              } else {
                                // Improved layout for larger screens with consistent spacing
                                return Column(
                                  children: [
                                    // First row of buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.shopping_cart, 
                                              'AMAZON', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const AmazonScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF146EB4), // Amazon brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://www.performics.com/in/wp-content/uploads/2023/06/amazon-3.jpg',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.checkroom, 
                                              'PETER', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const PeterEnglandScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF000000), // Peter England brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1c/Peter_England_logo.svg/1200px-Peter_England_logo.svg.png',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.store, 
                                              'RELIANCE', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const RelianceFreshScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFE4002B), // Reliance brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://knnindia.co.in/uploads/newsfiles/RelianceRetail-30-8-2022.jpg',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Names below first row
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: const [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'AMAZON',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'PETER',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'RELIANCE',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 15),
                                    // Second row of buttons
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.shopping_bag, 
                                              'FLIPKART', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const FlipkartScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFF2874F0), // Flipkart brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://i.pinimg.com/1200x/66/7c/ac/667cacace972342a23e0152a121ee3fd.jpg',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.checkroom, 
                                              'MYNTRA', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const MyntraScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFF33333), // Myntra brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://play-lh.googleusercontent.com/wpnNPYIrdHC3Q_bcFXGpwoMvFvvvQnZJHmFKzumq5ZTRZKIzfxURAUGOMqhPhVxnggY=w600-h300-pc0xffffff-pd',
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            child: _buildSpecialVoucherButton(
                                              Icons.restaurant, 
                                              'ZOMATO', 
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => const ZomatoScreen(),
                                                  ),
                                                );
                                              }, 
                                              const Color(0xFFE23744), // Zomato brand color
                                              isPremium: true,
                                              backgroundImageUrl: 'https://blog.ipleaders.in/wp-content/uploads/2021/08/zomato-infinity-dining-916x516-1.jpg',
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Names below second row
                                    const SizedBox(height: 5),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                      children: const [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'FLIPKART',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'MYNTRA',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 8),
                                            child: Text(
                                              'ZOMATO',
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF1E3A8A),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF1E3A8A),
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scanner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'History',
          ),
        ],
      ),
    );
  }

  Widget _buildSquareServiceButton(IconData icon, String label, VoidCallback onPressed, Color color, {bool isEnlarged = false}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isLargeScreen = constraints.maxWidth > 600;
        bool isMobile = constraints.maxWidth < 500;
        bool isVerySmallScreen = constraints.maxWidth < 350;
        
        // Calculate sizes with reduced dimensions to fix overflow
        double width = isEnlarged 
          ? (isLargeScreen ? 100 : isVerySmallScreen ? 50 : isMobile ? 60 : 80)
          : (isLargeScreen ? 70 : isVerySmallScreen ? 35 : isMobile ? 40 : 60);
          
        double height = isEnlarged 
          ? (isLargeScreen ? 100 : isVerySmallScreen ? 50 : isMobile ? 60 : 80)
          : (isLargeScreen ? 70 : isVerySmallScreen ? 35 : isMobile ? 40 : 60);
          
        double iconSize = isEnlarged 
          ? (isLargeScreen ? 40 : isVerySmallScreen ? 22 : isMobile ? 25 : 32)
          : (isLargeScreen ? 28 : isVerySmallScreen ? 16 : isMobile ? 18 : 24);
          
        double fontSize = isEnlarged 
          ? (isLargeScreen ? 14 : isVerySmallScreen ? 7 : isMobile ? 8 : 12)
          : (isLargeScreen ? 11 : isVerySmallScreen ? 5 : isMobile ? 6 : 9);

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: IconButton(
                icon: Icon(icon, color: const Color(0xFF1E3A8A), size: iconSize),
                onPressed: onPressed,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSpecialVoucherButton(IconData icon, String label, VoidCallback onPressed, Color color, {bool isPremium = false, String? backgroundImageUrl}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isLargeScreen = constraints.maxWidth > 600;
        bool isMobile = constraints.maxWidth < 500;
        bool isVerySmallScreen = constraints.maxWidth < 350;
        
        // Calculate sizes for premium design with appropriate dimensions
        double width = isPremium 
          ? (isLargeScreen ? 120 : isVerySmallScreen ? 70 : isMobile ? 80 : 100)
          : (isLargeScreen ? 100 : isVerySmallScreen ? 60 : isMobile ? 70 : 80);
          
        double height = isPremium 
          ? (isLargeScreen ? 120 : isVerySmallScreen ? 70 : isMobile ? 80 : 100)
          : (isLargeScreen ? 100 : isVerySmallScreen ? 60 : isMobile ? 70 : 80);
          
        double fontSize = isPremium 
          ? (isLargeScreen ? 14 : isVerySmallScreen ? 8 : isMobile ? 10 : 12)
          : (isLargeScreen ? 12 : isVerySmallScreen ? 7 : isMobile ? 9 : 10);
          
        Color borderColor = isPremium 
          ? const Color(0xFF1E3A8A).withOpacity(0.9)
          : const Color(0xFF1E3A8A);
          
        double borderWidth = isPremium ? 3.0 : 2.0;
        
        // Enhanced background with real application images
        Widget backgroundWidget;
        if (backgroundImageUrl != null && backgroundImageUrl.isNotEmpty) {
          backgroundWidget = Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                backgroundImageUrl,
                fit: BoxFit.cover,
                width: width,
                height: height,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to gradient if image fails to load
                  return Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [color.withOpacity(0.8), color],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  );
                },
              ),
            ),
          );
        } else {
          // Enhanced gradient background for premium design
          backgroundWidget = Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color.withOpacity(0.7), color],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
          );
        }

        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
          ),
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              side: BorderSide.none, // Remove button border
            ),
            child: Stack(
              children: [
                // Background (image or gradient)
                Positioned.fill(
                  child: backgroundWidget,
                ),
                // Content - no icon, only image
              ],
            ),
          ),
        );
      },
    );
  }
}