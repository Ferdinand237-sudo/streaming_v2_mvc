// VUE — GrilleEmissions
// Reçoit une liste d'émissions et un callback onTap ; affiche une grille réactive.

import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../models/emission.dart';
import 'carte_emission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final void Function(Emission emission) onTap;

  const GrilleEmissions({super.key, required this.emissions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (emissions.isEmpty) {
      return const Center(child: Text('Aucune émission trouvée.'));
    }
    return ResponsiveGridList(
      desiredItemWidth: 150, // largeur souhaitée d'une carte
      minSpacing: 12, // espace minimal entre les cartes
      children: emissions
          .map((e) => CarteEmission(emission: e, onTap: () => onTap(e)))
          .toList(),
    );
  }
}
