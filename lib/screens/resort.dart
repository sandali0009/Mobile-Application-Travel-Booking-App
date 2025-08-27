import 'package:flutter/material.dart';

class ResortScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Resorts"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text("Welcome to Resorts Page!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
