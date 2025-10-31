class Car {
  final String id;
  final String model;
  final String imageUrl;
  final double price;
  final String description;

  Car({
    required this.id,
    required this.model,
    required this.imageUrl,
    required this.price,
    required this.description,
  });

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      id: json['id'].toString(),
      model: json['model'] ?? 'Modèle inconnu',
      imageUrl: json['image'] ?? '',
      price: double.tryParse(json['price'].toString()) ?? 0.0,
      description: json['description'] ?? 'Pas de description',
    );
  }
}
