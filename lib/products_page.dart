import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'car.dart';
import 'mock_cars.dart';
import 'car_details_page.dart';

class ProductsPage extends StatefulWidget {
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late Future<List<Car>> futureCars;

  @override
  void initState() {
    super.initState();
    futureCars = Future.value(mockCars); // ✅ données simulées
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Produits")),
      body: FutureBuilder<List<Car>>(
        future: futureCars,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Erreur: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucune voiture trouvée"));
          }

          final cars = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              children: [
                // Carrousel
                CarouselSlider(
                  options: CarouselOptions(
                    height: 200,
                    autoPlay: true,
                    enlargeCenterPage: true,
                  ),
                  items: cars.map((car) {
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CarDetailsPage(car: car),
                        ),
                      ),
                      child: Image.network(
                        car.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                // Liste des voitures
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cars.length,
                  itemBuilder: (context, index) {
                    final car = cars[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: Image.network(car.imageUrl, width: 100, fit: BoxFit.cover),
                        title: Text(car.model),
                        subtitle: Text("\$${car.price.toStringAsFixed(2)}"),
                        trailing: ElevatedButton(
                          child: const Text("Acheter"),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Vous avez acheté ${car.model}!")),
                            );
                          },
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => CarDetailsPage(car: car)),
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
