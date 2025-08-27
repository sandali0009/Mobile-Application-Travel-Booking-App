import 'package:flutter/material.dart';

class HomestayScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Homestay"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text(
          "Welcome to Homestay Page!",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
