import 'package:authentification_project/login_page.dart';
import 'package:flutter/material.dart';
import 'register_page.dart'; //
import 'log.dart';
import 'home.dart';
import 'produits.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/', // Page de démarrage
      routes: {
        '/': (context) => MyHomePage(),
        '/login': (context) => LoginPage(),
        '/log' : (context) => Log(),
        '/home' : (context) => Home(),
        '/produits' : (context) => Produits(),


      },
      // Point d'entrée de l'interface utilisateur
    );
  }
}
