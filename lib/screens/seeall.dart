import 'package:flutter/material.dart';

class SeeAllScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("See All"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text("Welcome to See All Page!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
