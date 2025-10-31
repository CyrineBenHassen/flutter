import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Page Détails")),
      body: Center(child: Text("Bienvenue !", style: TextStyle(fontSize: 24))),
    );
  }
}
