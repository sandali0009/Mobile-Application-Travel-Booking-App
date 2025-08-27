import 'package:flutter/material.dart';

class LodgeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lodge"),
        backgroundColor: const Color.fromARGB(255, 97, 100, 243),
      ),
      body: Center(
        child: Text("Welcome to Lodge Page!", style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
