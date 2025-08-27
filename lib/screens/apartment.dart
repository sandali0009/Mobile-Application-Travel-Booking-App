import 'package:flutter/material.dart';

class ApartmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Apartment"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text(
          "Welcome to Apartment Page!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
