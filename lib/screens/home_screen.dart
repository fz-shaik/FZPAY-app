import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../services/image_cache_service.dart';
// import 'bank_selection_screen.dart';
import 'send_money_screen_basic.dart'; // Correct import for SendMoneyScreen
import 'transaction_history_screen.dart';
import 'qr_scanner_screen.dart';

// import 'travel_booking_screen.dart';
import 'flight_booking_screen.dart';
import 'bus_booking_screen.dart';
import 'train_booking_screen.dart';
import 'car_booking_screen.dart';
import 'amazon_screen.dart';
import 'peter_england_screen.dart';
import 'reliance_screen.dart';
import 'flipkart_screen.dart';
import 'myntra_screen.dart';
import 'zomato_screen.dart';
import 'notification_screen.dart';
import 'account_screen.dart';
import 'mobile_recharge_screen.dart';
import 'electricity_bill_screen.dart';
import 'rent_payment_screen.dart';
import 'dth_recharge_screen.dart';
import 'wifi_bill_screen.dart';
import 'bank_transfer_screen.dart';
import 'self_transfer_screen.dart';
import 'account_balance_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userPhone;

  const HomeScreen({
    super.key,
    this.userName = 'User',
    this.userPhone = '+91 9876543210',
  });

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
          MaterialPageRoute(
            builder: (context) => const TransactionHistoryScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Check if we're on a large screen (laptop/tablet mode)
          bool isLargeScreen = constraints.maxWidth > 600;
          bool isMobile = constraints.maxWidth < 500;
          bool isVerySmallScreen = constraints.maxWidth < 350;

          return Scaffold(
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Unified Header: AppBar + Banner
                      LayoutBuilder(
                        builder: (context, constraints) {
                          bool isLargeScreen = constraints.maxWidth > 600;
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(28),
                                bottomRight: Radius.circular(28),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.12),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(28),
                                bottomRight: Radius.circular(28),
                              ),
                              child: Column(
                                children: [
                                  // Safe area top padding
                                  SafeArea(
                                    bottom: false,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      child: Row(
                                        children: [
                                          const SizedBox(width: 8),
                                          Text(
                                          'FZ PAY',
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                            letterSpacing: 1.2,
                                          ),
                                        ),
                                        const Spacer(),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.notifications,
                                            color: Colors.black,
                                          ),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const NotificationScreen(),
                                              ),
                                            );
                                          },
                                        ),

                                        IconButton(
                                          icon: const Icon(
                                            Icons.account_circle,
                                            color: Colors.black,
                                          ),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const AccountScreen(),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                      ),
                                    ),
                                  ),
                                  // Banner image below the title bar
                                  Image.asset(
                                    'assets/images/banner.png',
                                    fit: BoxFit.cover,
                                    height: isLargeScreen
                                        ? 200
                                        : isMobile
                                        ? 160
                                        : 150,
                                    width: double.infinity,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 20),
                      // TO Section - With professional tag styling
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: isLargeScreen
                              ? 20
                              : isMobile
                              ? 10
                              : 15,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isLargeScreen
                                    ? 20
                                    : isVerySmallScreen
                                    ? 8
                                    : isMobile
                                    ? 10
                                    : 12,
                                vertical: isLargeScreen
                                    ? 12
                                    : isVerySmallScreen
                                    ? 5
                                    : isMobile
                                    ? 6
                                    : 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(
                                  isLargeScreen
                                      ? 30
                                      : isVerySmallScreen
                                      ? 15
                                      : 20,
                                ),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.send,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 22
                                        : isVerySmallScreen
                                        ? 12
                                        : isMobile
                                        ? 14
                                        : 16,
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 10
                                        : isVerySmallScreen
                                        ? 3
                                        : isMobile
                                        ? 4
                                        : 6,
                                  ),
                                  Text(
                                    'TO',
                                    style: TextStyle(
                                      fontSize: isLargeScreen
                                          ? 18
                                          : isVerySmallScreen
                                          ? 10
                                          : isMobile
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 8
                                        : isVerySmallScreen
                                        ? 2
                                        : isMobile
                                        ? 3
                                        : 4,
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 20
                                        : isVerySmallScreen
                                        ? 10
                                        : isMobile
                                        ? 12
                                        : 14,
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
                                  if (isVerySmallScreen &&
                                      constraints.maxWidth < 300) {
                                    return Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              child: _buildSquareServiceButton(
                                                Icons.phone_iphone,
                                                isLargeScreen
                                                    ? 'MOBILE\nNUMBER'
                                                    : 'MOBILE',
                                                () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          const SendMoneyScreen(),
                                                    ),
                                                  );
                                                },
                                                const Color(0xFFE1BEE7),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: _buildSquareServiceButton(
                                                Icons.account_balance,
                                                isLargeScreen
                                                    ? 'BANK\nACC'
                                                    : 'BANK',
                                                 () {
                                                   Navigator.push(
                                                     context,
                                                     MaterialPageRoute(
                                                       builder: (context) =>
                                                           const BankTransferScreen(),
                                                     ),
                                                   );
                                                 },
                                                const Color(0xFFD1C4E9),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              child: _buildSquareServiceButton(
                                                Icons.person,
                                                isLargeScreen
                                                    ? 'SELF\nACC'
                                                    : 'SELF',
                                                 () {
                                                   Navigator.push(
                                                     context,
                                                     MaterialPageRoute(
                                                       builder: (context) =>
                                                           const SelfTransferScreen(),
                                                     ),
                                                   );
                                                 },
                                                const Color(0xFFC5CAE9),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: _buildSquareServiceButton(
                                                Icons.account_balance_wallet,
                                                isLargeScreen
                                                    ? 'CHECK\nBALANCE'
                                                    : 'BALANCE',
                                                 () {
                                                   Navigator.push(
                                                     context,
                                                     MaterialPageRoute(
                                                       builder: (context) =>
                                                           const AccountBalanceScreen(),
                                                     ),
                                                   );
                                                 },
                                                const Color(0xFFBBDEFB),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Original horizontal layout
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _buildSquareServiceButton(
                                          Icons.phone_iphone,
                                          isLargeScreen
                                              ? 'MOBILE\nNUMBER'
                                              : isMobile
                                              ? 'MOBILE'
                                              : 'MOBILE',
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const SendMoneyScreen(),
                                              ),
                                            );
                                          },
                                          const Color(0xFFE1BEE7),
                                        ),
                                        _buildSquareServiceButton(
                                          Icons.account_balance,
                                          isLargeScreen
                                              ? 'BANK\nACC'
                                              : isMobile
                                              ? 'BANK'
                                              : 'BANK',
                                           () {
                                             Navigator.push(
                                               context,
                                               MaterialPageRoute(
                                                 builder: (context) =>
                                                     const BankTransferScreen(),
                                               ),
                                             );
                                           },
                                          const Color(0xFFD1C4E9),
                                        ),
                                        _buildSquareServiceButton(
                                          Icons.person,
                                          isLargeScreen
                                              ? 'SELF\nACC'
                                              : isMobile
                                              ? 'SELF'
                                              : 'SELF',
                                           () {
                                             Navigator.push(
                                               context,
                                               MaterialPageRoute(
                                                 builder: (context) =>
                                                     const SelfTransferScreen(),
                                               ),
                                             );
                                           },
                                          const Color(0xFFC5CAE9),
                                        ),
                                        _buildSquareServiceButton(
                                          Icons.account_balance_wallet,
                                          isLargeScreen
                                              ? 'CHECK\nBALANCE'
                                              : isMobile
                                              ? 'BALANCE'
                                              : 'BALANCE',
                                           () {
                                             Navigator.push(
                                               context,
                                               MaterialPageRoute(
                                                 builder: (context) =>
                                                     const AccountBalanceScreen(),
                                               ),
                                             );
                                           },
                                          const Color(0xFFBBDEFB),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                        ),
                        child: const Divider(
                          color: Colors.black,
                          thickness: 1,
                          height: 1,
                        ),
                      ),

                      // Recharge & Bills Section - With professional tag styling
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isLargeScreen
                                    ? 20
                                    : isVerySmallScreen
                                    ? 8
                                    : isMobile
                                    ? 10
                                    : 12,
                                vertical: isLargeScreen
                                    ? 12
                                    : isVerySmallScreen
                                    ? 5
                                    : isMobile
                                    ? 6
                                    : 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(
                                  isLargeScreen
                                      ? 30
                                      : isVerySmallScreen
                                      ? 15
                                      : 20,
                                ),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.phone_android,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 22
                                        : isVerySmallScreen
                                        ? 12
                                        : isMobile
                                        ? 14
                                        : 16,
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 10
                                        : isVerySmallScreen
                                        ? 3
                                        : isMobile
                                        ? 4
                                        : 6,
                                  ),
                                  Text(
                                    'RECHARGE & BILLS',
                                    style: TextStyle(
                                      fontSize: isLargeScreen
                                          ? 18
                                          : isVerySmallScreen
                                          ? 10
                                          : isMobile
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 8
                                        : isVerySmallScreen
                                        ? 2
                                        : isMobile
                                        ? 3
                                        : 4,
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 20
                                        : isVerySmallScreen
                                        ? 10
                                        : isMobile
                                        ? 12
                                        : 14,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: _buildSquareServiceButton(
                                            Icons.phone,
                                            'PHONE\nRECHARGE',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const MobileRechargeScreen(),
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: _buildSquareServiceButton(
                                            Icons.flash_on,
                                            'CURRENT\nBILL',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const ElectricityBillScreen(),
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: _buildSquareServiceButton(
                                            Icons.home,
                                            'RENT\nPAYMENT',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const RentPaymentScreen(),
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: _buildSquareServiceButton(
                                            Icons.tv,
                                            'DISH',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const DthRechargeScreen(),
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
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 2,
                                          ),
                                          child: _buildSquareServiceButton(
                                            Icons.wifi,
                                            'WIFI\nBILLS',
                                            () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      const WifiBillScreen(),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                        ),
                        child: const Divider(
                          color: Colors.black,
                          thickness: 1,
                          height: 1,
                        ),
                      ),

                      // Travel Booking Section - With professional tag styling
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                          vertical: 10,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isLargeScreen
                                    ? 20
                                    : isVerySmallScreen
                                    ? 8
                                    : isMobile
                                    ? 10
                                    : 12,
                                vertical: isLargeScreen
                                    ? 12
                                    : isVerySmallScreen
                                    ? 5
                                    : isMobile
                                    ? 6
                                    : 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(
                                  isLargeScreen
                                      ? 30
                                      : isVerySmallScreen
                                      ? 15
                                      : 20,
                                ),
                                border: Border.all(
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.airplanemode_active,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 22
                                        : isVerySmallScreen
                                        ? 12
                                        : isMobile
                                        ? 14
                                        : 16,
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 10
                                        : isVerySmallScreen
                                        ? 3
                                        : isMobile
                                        ? 4
                                        : 6,
                                  ),
                                  Text(
                                    'TRAVEL BOOKING',
                                    style: TextStyle(
                                      fontSize: isLargeScreen
                                          ? 18
                                          : isVerySmallScreen
                                          ? 10
                                          : isMobile
                                          ? 12
                                          : 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(
                                    width: isLargeScreen
                                        ? 8
                                        : isVerySmallScreen
                                        ? 2
                                        : isMobile
                                        ? 3
                                        : 4,
                                  ),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.black,
                                    size: isLargeScreen
                                        ? 20
                                        : isVerySmallScreen
                                        ? 10
                                        : isMobile
                                        ? 12
                                        : 14,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 2,
                                            ),
                                            child: _buildSquareServiceButton(
                                              Icons.flight,
                                              'FLIGHTS',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const FlightBookingScreen(),
                                                  ),
                                                );
                                              },
                                              const Color(0xFFE1BEE7),
                                              isEnlarged:
                                                  true, // Enlarged field
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 2,
                                            ),
                                            child: _buildSquareServiceButton(
                                              Icons.directions_bus,
                                              'BUS',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const BusBookingScreen(),
                                                  ),
                                                );
                                              },
                                              const Color(0xFFD1C4E9),
                                              isEnlarged:
                                                  true, // Enlarged field
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 2,
                                            ),
                                            child: _buildSquareServiceButton(
                                              Icons.train,
                                              'TRAIN',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const TrainBookingScreen(),
                                                  ),
                                                );
                                              },
                                              const Color(0xFFC5CAE9),
                                              isEnlarged:
                                                  true, // Enlarged field
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 2,
                                            ),
                                            child: _buildSquareServiceButton(
                                              Icons.directions_car,
                                              'CARS',
                                              () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const CarBookingScreen(),
                                                  ),
                                                );
                                              },
                                              const Color(0xFFBBDEFB),
                                              isEnlarged:
                                                  true, // Enlarged field
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    // Original horizontal layout with enlarged fields
                                    return Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _buildSquareServiceButton(
                                          Icons.flight,
                                          'FLIGHTS',
                                          () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const FlightBookingScreen(),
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
                                                builder: (context) =>
                                                    const BusBookingScreen(),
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
                                                builder: (context) =>
                                                    const TrainBookingScreen(),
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
                                                builder: (context) =>
                                                    const CarBookingScreen(),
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
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                        ),
                        child: const Divider(
                          color: Colors.black,
                          thickness: 1,
                          height: 1,
                        ),
                      ),

                      // Brand Vouchers Section - With professional tag styling
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                          vertical: 10,
                        ),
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
                                  color: Colors.black,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.card_giftcard,
                                    color: Colors.black,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 6),
                                  const Text(
                                    'BRAND VOUCHERS',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.arrow_forward,
                                    color: Colors.black,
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
                                  bool isMobile = constraints.maxWidth < 500;

                                  if (isMobile) {
                                    return Column(
                                      children: [
                                        // First row of buttons
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.shopping_cart,
                                                  'AMAZON',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const AmazonScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFF146EB4),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/amazon.png',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.checkroom,
                                                  'PETER',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const PeterEnglandScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFF000000),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/peter_england.png',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.store,
                                                  'RELIANCE',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const RelianceScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFFE4002B),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/reliance.jpg',
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: const [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'AMAZON',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'PETER',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'RELIANCE',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 10),
                                        // Second row of buttons
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.shopping_bag,
                                                  'FLIPKART',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const FlipkartScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFF2874F0),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/flipkart.jpg',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.checkroom,
                                                  'MYNTRA',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const MyntraScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFFF33333),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/myntra.jpg',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.restaurant,
                                                  'ZOMATO',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const ZomatoScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(0xFFE23744),
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/zomato.jpg',
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: const [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'FLIPKART',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'MYNTRA',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'ZOMATO',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.shopping_cart,
                                                  'AMAZON',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const AmazonScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFF146EB4,
                                                  ), // Amazon brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/amazon.png',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.checkroom,
                                                  'PETER',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const PeterEnglandScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFF000000,
                                                  ), // Peter England brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/peter_england.png',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.store,
                                                  'RELIANCE',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const RelianceScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFFE4002B,
                                                  ), // Reliance brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/reliance.jpg',
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        // Names below first row
                                        const SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: const [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'AMAZON',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'PETER',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'RELIANCE',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 15),
                                        // Second row of buttons
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.shopping_bag,
                                                  'FLIPKART',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder:
                                                            (context) =>
                                                                const FlipkartScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFF2874F0,
                                                  ), // Flipkart brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/flipkart.jpg',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.checkroom,
                                                  'MYNTRA',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const MyntraScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFFF33333,
                                                  ), // Myntra brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/myntra.jpg',
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                    ),
                                                child: _buildSpecialVoucherButton(
                                                  Icons.restaurant,
                                                  'ZOMATO',
                                                  () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            const ZomatoScreen(),
                                                      ),
                                                    );
                                                  },
                                                  const Color(
                                                    0xFFE23744,
                                                  ), // Zomato brand color
                                                  isPremium: true,
                                                  backgroundImageUrl:
                                                      'assets/images/zomato.jpg',
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        // Names below second row
                                        const SizedBox(height: 5),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: const [
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'FLIPKART',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'MYNTRA',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 1,
                                              child: Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8,
                                                ),
                                                child: Text(
                                                  'ZOMATO',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black,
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

                      // Separator line
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                        ),
                        child: const Divider(
                          color: Colors.black,
                          thickness: 1,
                          height: 1,
                        ),
                      ),

                      // Cashback Section - Unique Premium Design
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: isMobile ? 10 : 20,
                          vertical: 15,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(left: 4, bottom: 12),
                              child: Text(
                                'Rewards & Referrals',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                  letterSpacing: -0.5,
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              height: 140,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF0D47A1).withOpacity(0.3),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: Stack(
                                  children: [
                                    // Decorative Background Shapes
                                    Positioned(
                                      right: -30,
                                      top: -30,
                                      child: Container(
                                        width: 150,
                                        height: 150,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white.withOpacity(0.1),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: -20,
                                      bottom: -40,
                                      child: Container(
                                        width: 100,
                                        height: 100,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white.withOpacity(0.05),
                                        ),
                                      ),
                                    ),
                                    
                                    // Card Content
                                    Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                  decoration: BoxDecoration(
                                                    color: Colors.yellow[700],
                                                    borderRadius: BorderRadius.circular(20),
                                                  ),
                                                  child: const Text(
                                                    'LIMITED OFFER',
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 10,
                                                      fontWeight: FontWeight.bold,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(height: 10),
                                                const Text(
                                                  'Refer & Win ₹100',
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  'Cashback on referral',
                                                  style: TextStyle(
                                                    color: Colors.white.withOpacity(0.8),
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(12),
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.celebration,
                                                  color: Color(0xFF0D47A1),
                                                  size: 32,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              const Text(
                                                'REFER NOW',
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                  letterSpacing: 1,
                                                ),
                                              ),
                                            ],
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

                      // Footer Attribution - Minimalist Trust Signature Style
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'people ',
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                Icon(
                                  Icons.favorite,
                                  color: Colors.red.withOpacity(0.7),
                                  size: 14,
                                ),
                                Text(
                                  ' FZ PAY',
                                  style: TextStyle(
                                    color: Colors.grey[800],
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              width: 40,
                              height: 1.5,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(1),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'MADE IN INDIA',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 2.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  '🇮🇳',
                                  style: TextStyle(
                                    fontSize: 14,
                                    shadows: [
                                      Shadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFF1E3A8A),
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scanner',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }

  Widget _buildSquareServiceButton(
    IconData icon,
    String label,
    VoidCallback onPressed,
    Color color, {
    bool isEnlarged = false,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isLargeScreen = constraints.maxWidth > 600;
        bool isMobile = constraints.maxWidth < 500;
        bool isVerySmallScreen = constraints.maxWidth < 350;

        // Calculate sizes with reduced dimensions to fix overflow
        double width = isEnlarged
            ? (isLargeScreen
                  ? 100
                  : isVerySmallScreen
                  ? 50
                  : isMobile
                  ? 60
                  : 80)
            : (isLargeScreen
                  ? 70
                  : isVerySmallScreen
                  ? 35
                  : isMobile
                  ? 40
                  : 60);

        double height = isEnlarged
            ? (isLargeScreen
                  ? 100
                  : isVerySmallScreen
                  ? 50
                  : isMobile
                  ? 60
                  : 80)
            : (isLargeScreen
                  ? 70
                  : isVerySmallScreen
                  ? 35
                  : isMobile
                  ? 40
                  : 60);

        double iconSize = isEnlarged
            ? (isLargeScreen
                  ? 40
                  : isVerySmallScreen
                  ? 22
                  : isMobile
                  ? 25
                  : 32)
            : (isLargeScreen
                  ? 28
                  : isVerySmallScreen
                  ? 16
                  : isMobile
                  ? 18
                  : 24);

        double fontSize = isEnlarged
            ? (isLargeScreen
                  ? 14
                  : isVerySmallScreen
                  ? 7
                  : isMobile
                  ? 8
                  : 12)
            : (isLargeScreen
                  ? 11
                  : isVerySmallScreen
                  ? 5
                  : isMobile
                  ? 6
                  : 9);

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
                icon: Icon(
                  icon,
                  color: Colors.black,
                  size: iconSize,
                ),
                onPressed: onPressed,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSpecialVoucherButton(
    IconData icon,
    String label,
    VoidCallback onPressed,
    Color color, {
    bool isPremium = false,
    String? backgroundImageUrl,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isLargeScreen = constraints.maxWidth > 600;
        bool isMobile = constraints.maxWidth < 500;
        bool isVerySmallScreen = constraints.maxWidth < 350;

        // Calculate sizes for premium design with appropriate dimensions
        double width = isPremium
            ? (isLargeScreen
                  ? 120
                  : isVerySmallScreen
                  ? 70
                  : isMobile
                  ? 80
                  : 100)
            : (isLargeScreen
                  ? 100
                  : isVerySmallScreen
                  ? 60
                  : isMobile
                  ? 70
                  : 80);

        double height = isPremium
            ? (isLargeScreen
                  ? 120
                  : isVerySmallScreen
                  ? 70
                  : isMobile
                  ? 80
                  : 100)
            : (isLargeScreen
                  ? 100
                  : isVerySmallScreen
                  ? 60
                  : isMobile
                  ? 70
                  : 80);

        // Font size calculation (commented out but kept for future use)
        // double fontSize = isPremium
        //     ? (isLargeScreen
        //           ? 14
        //           : isVerySmallScreen
        //           ? 8
        //           : isMobile
        //           ? 10
        //           : 12)
        //     : (isLargeScreen
        //           ? 12
        //           : isVerySmallScreen
        //           ? 7
        //           : isMobile
        //           ? 9
        //           : 10);

        // Border color calculation (commented out but kept for future use)
        // Color borderColor = isPremium
        //     ? const Color(0xFF1E3A8A).withOpacity(0.9)
        //     : const Color(0xFF1E3A8A);

        // Border width calculation (commented out but kept for future use)
        // double borderWidth = isPremium ? 3.0 : 2.0;

        // Enhanced background with real application images
        Widget backgroundWidget;
        if (backgroundImageUrl != null && backgroundImageUrl.isNotEmpty) {
          bool isAsset =
              backgroundImageUrl.startsWith('assets/') ||
              backgroundImageUrl.startsWith('images/');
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
              child: isAsset
                  ? Image.asset(
                      // Normalize path: Flutter Web engine adds 'assets/' automatically, so we remove it to avoid 'assets/assets/'
                      kIsWeb && backgroundImageUrl.startsWith('assets/')
                          ? backgroundImageUrl.replaceFirst('assets/', '')
                          : (backgroundImageUrl.startsWith('assets/')
                                ? backgroundImageUrl
                                : 'assets/$backgroundImageUrl'),
                      fit: BoxFit.cover,
                      width: width,
                      height: height,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [color.withOpacity(0.8), color],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Icon(
                              icon,
                              color: Colors.white,
                              size: width * 0.4,
                            ),
                          ),
                        );
                      },
                    )
                  : Image.network(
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
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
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
                Positioned.fill(child: backgroundWidget),
                // Content - no icon, only image
              ],
            ),
          ),
        );
      },
    );
  }
}
