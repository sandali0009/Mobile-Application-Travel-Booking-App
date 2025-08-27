import 'package:flutter/material.dart';


class SearchScreen extends StatelessWidget {
  final Color primaryColor = const Color.fromARGB(255, 28, 2, 99);
  final Color accentColor = const Color.fromARGB(255, 27, 189, 238);

  final List<String> recentSearches = [
    "Maldives",
    "Paris",
    "Bali",
    "Tokyo",
    "New York"
  ];

  final List<Map<String, String>> suggestions = [
    {"name": "Santorini, Greece", "image": "assets/search1.jpg"},
    {"name": "Kyoto, Japan", "image": "assets/search2.jpg"},
    {"name": "Dubai, UAE", "image": "assets/search3.jpg"},
    {"name": "Rome, Italy", "image": "assets/search4.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search Bar
          Container(
            color: primaryColor,
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color.fromARGB(255, 177, 227, 236),
                hintText: 'Search destinations...',
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.all(8),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          // Recent Searches
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Recent Searches",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8),
          Container(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: recentSearches.length,
              separatorBuilder: (_, __) => SizedBox(width: 8),
              itemBuilder: (context, index) {
                return Chip(
                  label: Text(recentSearches[index]),
                  backgroundColor: Colors.grey[200],
                );
              },
            ),
          ),

          SizedBox(height: 16),

          // Suggestions List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Suggestions for you",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 8),

          Expanded(
            child: ListView.builder(
              itemCount: suggestions.length,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(12),
                        ),
                        child: Image.asset(
                          suggestions[index]["image"]!,
                          width: 100,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          suggestions[index]["name"]!,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios,
                          size: 16, color: Colors.grey),
                      SizedBox(width: 8),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

