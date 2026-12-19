// MODÈLE (service métier) — génération aléatoire de diffusions.
// Pur Dart : aucun import Flutter. Testable sans interface.

import 'dart:math';

import '../models/diffusion.dart';

class DiffusionGenerator {
  final Random _aleatoire;
  final DateTime Function() _maintenant;

  /// [seed] permet d'obtenir toujours le même résultat (utile pour les tests).
  /// [maintenant] permet d'injecter une date fixe dans les tests.
  DiffusionGenerator({int? seed, DateTime Function()? maintenant})
      : _aleatoire = Random(seed),
        _maintenant = maintenant ?? DateTime.now;

  /// Génère [nombre] diffusions sur les 12 derniers mois,
  /// d'une durée de 20 à 119 minutes, triées de la plus récente à la plus ancienne.
  List<Diffusion> generer({int nombre = 5}) {
    if (nombre <= 0) return [];
    final reference = _maintenant();
    final diffusions = List.generate(nombre, (i) {
      return Diffusion(
        numero: i + 1,
        date: reference.subtract(Duration(days: _aleatoire.nextInt(365))),
        duree: Duration(minutes: 20 + _aleatoire.nextInt(100)),
      );
    });
    diffusions.sort((a, b) => b.date.compareTo(a.date));
    return diffusions;
  }
}
