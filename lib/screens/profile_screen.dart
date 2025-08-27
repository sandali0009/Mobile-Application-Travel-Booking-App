import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Color primaryColor = const Color.fromARGB(255, 28, 2, 99);
  final Color accentColor = const Color.fromARGB(255, 27, 189, 238);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              padding: EdgeInsets.symmetric(vertical: 24, horizontal: 150),
              color: primaryColor,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage("assets/profile.jpg"),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Donna Stroupe",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "donna@example.com",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  SizedBox(height: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      // Edit profile action
                    },
                    icon: Icon(Icons.edit, size: 18),
                    label: Text("Edit Profile"),
                  ),
                ],
              ),
            ),

            // Stats
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat("Trips", "12"),
                  _buildStat("Wishlist", "5"),
                  _buildStat("Reviews", "8"),
                ],
              ),
            ),

            Divider(),

            // Menu Options
            _buildMenuItem(Icons.settings, "Account Settings", () {}),
            _buildMenuItem(Icons.credit_card, "Payment Methods", () {}),
            _buildMenuItem(Icons.help_outline, "Help & Support", () {}),
            _buildMenuItem(Icons.privacy_tip_outlined, "Privacy Policy", () {}),
            _buildMenuItem(Icons.logout, "Logout", () {
              // Logout action
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
