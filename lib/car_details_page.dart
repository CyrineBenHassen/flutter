import 'package:flutter/material.dart';
import 'car.dart';

class CarDetailsPage extends StatelessWidget {
  final Car car;
  const CarDetailsPage({required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(car.model)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network(car.imageUrl, height: 250, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(car.model, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("\$${car.price.toStringAsFixed(2)}", style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            Text(car.description),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Vous avez acheté ${car.model}!")),
                );
              },
              child: const Text("Acheter"),
            )
          ],
        ),
      ),
    );
  }
}
