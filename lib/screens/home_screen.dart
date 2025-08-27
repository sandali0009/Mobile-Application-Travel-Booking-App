import 'package:flutter/material.dart';
import 'resort.dart'; // Import your Resort page
import 'homestay.dart'; // Import your Homestay page
import 'hotel.dart'; // Import your Hotel page
import 'lodge.dart'; // Import your Lodge page
import 'villa.dart'; // Import your Villa page
import 'apartment.dart'; // Import your Apartment page
import 'hostel.dart'; // Import your Hostel page
import 'seeall.dart'; // Import your See All page

class HomeScreen extends StatelessWidget {
  final List<Map<String, String>> categories = [
    {"name": "Resort", "icon": "🏖️"},
    {"name": "Homestay", "icon": "🏡"},
    {"name": "Hotel", "icon": "🏨"},
    {"name": "Lodge", "icon": "🛏️"},
    {"name": "Villa", "icon": "🏘️"},
    {"name": "Apartment", "icon": "🏢"},
    {"name": "Hostel", "icon": "🏚️"},
    {"name": "See all", "icon": "🔍"},
  ];

  // Map category names to screens
  final Map<String, Widget> categoryScreens = {
    "Resort": ResortScreen(),
    "Homestay": HomestayScreen(),
    "Hotel": HotelScreen(),
    "Lodge": LodgeScreen(),
    "Villa": VillaScreen(),
    "Apartment": ApartmentScreen(),
    "Hostel": HostelScreen(),
    "See all": SeeAllScreen(),
    // Add more mappings when you create other pages
  };

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              color: Color.fromARGB(255, 28, 2, 99),
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.waves,
                        color: const Color.fromARGB(255, 178, 231, 235),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color.fromARGB(255, 177, 227, 236),
                            hintText: 'Search here ...',
                            prefixIcon: Icon(Icons.search),
                            contentPadding: EdgeInsets.all(8),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage("assets/profile.jpg"),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Welcome!\nDonna Stroupe",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 160, 232, 241),
                        ),
                      ),
                      Spacer(),
                      Icon(
                        Icons.notifications,
                        color: const Color.fromARGB(255, 176, 226, 233),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Category Section with 4x2 Grid
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Category",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.menu),
                    ],
                  ),
                  SizedBox(height: 16),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: categories.map((category) {
                      return InkWell(
                        onTap: () {
                          if (categoryScreens.containsKey(category["name"])) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    categoryScreens[category["name"]]!,
                              ),
                            );
                          }
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Color.fromARGB(255, 54, 46, 146),
                              child: Text(
                                category["icon"]!,
                                style: TextStyle(fontSize: 24),
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              category["name"]!,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // Popular Destinations
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  Text(
                    "Popular Destination",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Icon(Icons.menu),
                ],
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) => Container(
                  width: 120,
                  margin: EdgeInsets.only(left: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage("assets/popular${index + 1}.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

            // Recommended Section
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Text(
                    "Recommended",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 2,
                itemBuilder: (context, index) => Container(
                  width: 200,
                  margin: EdgeInsets.only(left: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage("assets/recommend${index + 1}.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
