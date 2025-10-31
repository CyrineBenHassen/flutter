import 'package:flutter/material.dart';
import 'home_page.dart';      // Page avec les onglets Produits / À propos / Profil

import 'details_page.dart';   // si tu as déjà la page détails

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Car App',
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),      // HomePage avec onglets
      
       
        '/details': (context) => DetailsPage(), // Page détails voiture
      },
    );

  }
}
