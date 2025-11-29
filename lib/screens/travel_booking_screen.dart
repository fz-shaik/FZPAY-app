import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart'; // Added for better image loading
import '../services/image_cache_service.dart'; // Import image cache service

class TravelBookingScreen extends StatefulWidget {
  final String travelType;
  
  const TravelBookingScreen({super.key, required this.travelType});

  @override
  State<TravelBookingScreen> createState() => _TravelBookingScreenState();
}

class _TravelBookingScreenState extends State<TravelBookingScreen> {
  String? _selectedFrom;
  String? _selectedTo;
  DateTime? _selectedDate;
  DateTime? _returnDate;
  int _passengers = 1;
  String? _selectedClass;
  
  // Sample locations
  final List<String> _locations = [
    'Mumbai',
    'Delhi',
    'Bangalore',
    'Hyderabad',
    'Chennai',
    'Kolkata',
    'Pune',
    'Ahmedabad',
  ];
  
  // Sample classes based on travel type
  late List<String> _classes;
  
  // Sample bookings with better images
  final List<Map<String, dynamic>> _bookings = [
    {
      'vehicle': 'IndiGo',
      'model': 'A320',
      'from': 'Mumbai',
      'to': 'Delhi',
      'departure': '08:30 AM',
      'arrival': '11:00 AM',
      'duration': '2h 30m',
      'price': '₹4,500',
      'image': 'https://images.livemint.com/img/2021/07/13/original/b5afe0de-a2b4-11eb-9703-d2c358e85cf6_1626174820288.jpg',
    },
    {
      'vehicle': 'Vistara',
      'model': 'B737',
      'from': 'Mumbai',
      'to': 'Delhi',
      'departure': '02:15 PM',
      'arrival': '04:45 PM',
      'duration': '2h 30m',
      'price': '₹5,200',
      'image': 'https://traveljingles.com/wp-content/uploads/2023/01/Vistara_11zon-scaled.jpg',
    },
    {
      'vehicle': 'Air India',
      'model': 'A321',
      'from': 'Mumbai',
      'to': 'Delhi',
      'departure': '07:00 PM',
      'arrival': '09:30 PM',
      'duration': '2h 30m',
      'price': '₹4,800',
      'image': 'https://pragativadi.com/wp-content/uploads/2025/06/Air-India-reduces-flights-on-16-international-routes-suspends-3-routes-640x375.jpg',
    },
    {
      'vehicle': 'Emirates',
      'model': 'A380',
      'from': 'Mumbai',
      'to': 'Dubai',
      'departure': '10:00 PM',
      'arrival': '12:00 AM',
      'duration': '3h 00m',
      'price': '₹12,500',
      'image': 'https://www.reuters.com/resizer/v2/PAQQUGLAERM7JKQFRYPTVUZAZE.jpg?auth=0ff76bf3e7bde5bfbfed11c0239a86736c04e294ab2d50b9cc195a24bf498d11&width=4471&quality=80',
    },
  ];

  @override
  void initState() {
    super.initState();
    
    // Set classes based on travel type
    switch (widget.travelType) {
      case 'Flights':
        _classes = ['Economy', 'Premium Economy', 'Business', 'First'];
        _selectedClass = 'Economy';
        break;
      case 'Bus':
        _classes = ['Sleeper', 'Seater', 'AC Sleeper', 'AC Seater'];
        _selectedClass = 'AC Seater';
        break;
      case 'Train':
        _classes = ['Sleeper', '3A', '2A', '1A'];
        _selectedClass = '3A';
        break;
      case 'Cars':
        _classes = ['Hatchback', 'Sedan', 'SUV', 'Luxury'];
        _selectedClass = 'Sedan';
        break;
      default:
        _classes = ['Standard'];
        _selectedClass = 'Standard';
    }
    
    // Update bookings based on travel type
    if (widget.travelType == 'Bus') {
      _bookings.clear();
      _bookings.addAll([
        {
          'vehicle': 'Volvo',
          'model': 'AC Multi Axle',
          'from': 'Mumbai',
          'to': 'Pune',
          'departure': '08:30 AM',
          'arrival': '11:00 AM',
          'duration': '2h 30m',
          'price': '₹450',
          'image': 'https://blog.intrcity.com/wp-content/uploads/2025/08/volvo-bus.jpg',
        },
        {
          'vehicle': 'Mercedes Benz',
          'model': 'AC Seater',
          'from': 'Mumbai',
          'to': 'Ahmedabad',
          'departure': '02:15 PM',
          'arrival': '04:45 PM',
          'duration': '5h 30m',
          'price': '₹850',
          'image': 'https://i.ndtvimg.com/i/2015-12/mercedes-benz-bus-827_827x510_61450773888.jpg',
        },
        {
          'vehicle': 'Scania',
          'model': 'AC Sleeper',
          'from': 'Mumbai',
          'to': 'Bangalore',
          'departure': '07:00 PM',
          'arrival': '09:30 PM',
          'duration': '12h 30m',
          'price': '₹1,200',
          'image': 'https://thumbs.dreamstime.com/b/white-scania-touring-bus-road-summer-salo-finland-august-coach-salo-tourist-coach-chinese-build-58739082.jpg',
        },
      ]);
    } else if (widget.travelType == 'Train') {
      _bookings.clear();
      _bookings.addAll([
        {
          'vehicle': 'Rajdhani Express',
          'model': 'Superfast',
          'from': 'Mumbai',
          'to': 'Delhi',
          'departure': '08:30 AM',
          'arrival': '11:00 AM',
          'duration': '15h 30m',
          'price': '₹2,500',
          'image': 'https://blog.railmitra.com/wp-content/uploads/2021/01/rajdhani-L_571_855.jpg',
        },
        {
          'vehicle': 'Shatabdi Express',
          'model': 'Express',
          'from': 'Mumbai',
          'to': 'Ahmedabad',
          'departure': '02:15 PM',
          'arrival': '04:45 PM',
          'duration': '5h 30m',
          'price': '₹1,200',
          'image': 'https://english.cdn.zeenews.com/sites/default/files/2022/08/11/1076228-untitled-design-2022-08-11t141506.233.jpg',
        },
        {
          'vehicle': 'Duronto Express',
          'model': 'Superfast',
          'from': 'Mumbai',
          'to': 'Bangalore',
          'departure': '07:00 PM',
          'arrival': '09:30 PM',
          'duration': '18h 30m',
          'price': '₹1,800',
          'image': 'https://i.pinimg.com/736x/e0/ea/d9/e0ead971af4765d1bdc44a9ad1d0fec5.jpg',
        },
      ]);
    } else if (widget.travelType == 'Cars') {
      _bookings.clear();
      _bookings.addAll([
        {
          'vehicle': 'Maruti Suzuki Swift',
          'model': 'Hatchback',
          'from': 'Mumbai',
          'to': 'Pune',
          'departure': '08:30 AM',
          'arrival': '11:00 AM',
          'duration': '2h 30m',
          'price': '₹2,500/day',
          'image': 'https://img.autocarindia.com/mmv_images/colors/20250704041855_Maruti_Suzuki_Swift_Pearl_Arctic_White[1].jpg?w=640&q=75',
        },
        {
          'vehicle': 'Hyundai Creta',
          'model': 'SUV',
          'from': 'Mumbai',
          'to': 'Ahmedabad',
          'departure': '02:15 PM',
          'arrival': '04:45 PM',
          'duration': '5h 30m',
          'price': '₹3,500/day',
          'image': 'https://www.hyundai.com/content/dam/hyundai/in/en/data/find-a-car/Creta/Highlights/mob/cretagalleryb1.jpg',
        },
        {
          'vehicle': 'Toyota Innova',
          'model': 'MPV',
          'from': 'Mumbai',
          'to': 'Bangalore',
          'departure': '07:00 PM',
          'arrival': '09:30 PM',
          'duration': '12h 30m',
          'price': '₹5,000/day',
          'image': 'https://www.carandbike.com/_next/image?url=https%3A%2F%2Fimages.carandbike.com%2Fcar-images%2Flarge%2Ftoyota%2Finnova-crysta%2Ftoyota-innova-crysta.jpg%3Fv%3D29&w=1600&q=75',
        },
      ]);
    }
    
    // Preload booking images
    final bookingImages = _bookings.map((booking) => booking['image'] as String).toList();
    ImageCacheService.preloadImages(bookingImages);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.travelType} Booking'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search section
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // From and To selection
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedFrom,
                          hint: const Text('From'),
                          items: _locations.map((String location) {
                            return DropdownMenuItem<String>(
                              value: location,
                              child: Text(location),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedFrom = newValue;
                            });
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedTo,
                          hint: const Text('To'),
                          items: _locations.map((String location) {
                            return DropdownMenuItem<String>(
                              value: location,
                              child: Text(location),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedTo = newValue;
                            });
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Date selection
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (pickedDate != null) {
                              setState(() {
                                _selectedDate = pickedDate;
                              });
                            }
                          },
                          child: AbsorbPointer(
                            child: TextField(
                              controller: TextEditingController(
                                text: _selectedDate == null
                                    ? 'Departure Date'
                                    : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Departure Date',
                                prefixIcon: Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now().add(const Duration(days: 365)),
                            );
                            if (pickedDate != null) {
                              setState(() {
                                _returnDate = pickedDate;
                              });
                            }
                          },
                          child: AbsorbPointer(
                            child: TextField(
                              controller: TextEditingController(
                                text: _returnDate == null
                                    ? 'Return Date'
                                    : '${_returnDate!.day}/${_returnDate!.month}/${_returnDate!.year}',
                              ),
                              decoration: const InputDecoration(
                                hintText: 'Return Date',
                                prefixIcon: Icon(Icons.calendar_today),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(Radius.circular(10)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Passengers and class selection
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          initialValue: _passengers,
                          hint: const Text('Passengers'),
                          items: List.generate(10, (index) => index + 1).map((int count) {
                            return DropdownMenuItem<int>(
                              value: count,
                              child: Text('$count Passenger${count > 1 ? 's' : ''}'),
                            );
                          }).toList(),
                          onChanged: (int? newValue) {
                            setState(() {
                              _passengers = newValue!;
                            });
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedClass,
                          hint: const Text('Class'),
                          items: _classes.map((String className) {
                            return DropdownMenuItem<String>(
                              value: className,
                              child: Text(className),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedClass = newValue;
                            });
                          },
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(10)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Search button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Implement search functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E3A8A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Search',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Available bookings
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Available Options',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _bookings.length,
                    itemBuilder: (context, index) {
                      final booking = _bookings[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.1),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Image section
                            Container(
                              height: 150,
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              ),
                              child: CachedNetworkImage(
                                imageUrl: booking['image'],
                                fit: BoxFit.contain,
                                alignment: Alignment.centerLeft,
                                placeholder: (context, url) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: Color(0xFF1E3A8A),
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                    child: Icon(
                                      Icons.image_not_supported,
                                      color: Color(0xFF1E3A8A),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            
                            // Details section
                            Padding(
                              padding: const EdgeInsets.all(15),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        booking['vehicle'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        booking['price'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF1E3A8A),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    booking['model'],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  
                                  // Route and timing
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            booking['from'],
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            booking['departure'],
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            booking['duration'],
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const Icon(
                                            Icons.arrow_forward,
                                            size: 20,
                                            color: Colors.grey,
                                          ),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            booking['to'],
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            booking['arrival'],
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  
                                  const SizedBox(height: 15),
                                  
                                  // Book now button
                                  SizedBox(
                                    width: double.infinity,
                                    height: 40,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        // Implement booking functionality
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1E3A8A),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(5),
                                        ),
                                      ),
                                      child: const Text(
                                        'Book Now',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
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
          ],
        ),
      ),
    );
  }
}