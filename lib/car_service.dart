import 'dart:convert';
import 'package:http/http.dart' as http;
import 'car.dart';

class CarService {
  static const String url = "https://corsproxy.io/https://auto.dev/api/listings?apikey=ZrQEPSkKb3Vzc2VtYW1hbnNvdXJpNEBnbWFpbC5jb20=";

  static Future<List<Car>> fetchCars() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Car.fromJson(json)).toList();
    } else {
      throw Exception('Erreur lors du chargement des voitures');
    }
  }
}
