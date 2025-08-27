import 'package:flutter/material.dart';

class HostelScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hostel"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text(
          "Welcome to Hostel Page!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
