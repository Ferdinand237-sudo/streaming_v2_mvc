// =============================================================================
// Activité n°1 — VERSION 2 : application d'émissions de streaming en MVC
// main.dart assemble l'application : il crée le contrôleur et le passe à la
// page d'accueil.
//   models/       -> données + règles métier (Emission, Diffusion)
//   services/     -> sources de données et génération (côté modèle)
//   controllers/  -> EmissionController (coordination, données observables)
//   views/        -> widgets d'affichage uniquement
// =============================================================================

import 'package:flutter/material.dart';

import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  runApp(MonApplication(controller: EmissionController()));
}

class MonApplication extends StatelessWidget {
  final EmissionController controller;

  const MonApplication({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vos émissions en streaming',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.amber),
      home: HomePage(controller: controller),
    );
  }
}
