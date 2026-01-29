import 'package:flutter/material.dart';
import 'package:taxi_xongo_mairie/pages/login_page.dart';

import 'package:flutter/material.dart';
import 'pages/login_page.dart'; // Vérifie le chemin de tes dossiers

void main() async {
  // INDISPENSABLE pour que SharedPreferences fonctionne au démarrage
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const TaxiXongoApp());
}

class TaxiXongoApp extends StatelessWidget {
  const TaxiXongoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mairie de Congo - Contrôle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: LoginPage(),
    );
  }
}
