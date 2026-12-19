// CONTRÔLEUR — EmissionController
// Coordonne la vue et le modèle :
//  - charge les émissions depuis le service (modèle),
//  - expose des données observables (ValueNotifier) que la vue écoute,
//  - reçoit les actions de la vue (sélection, favori, recherche).
// Il ne contient AUCUN widget et ne fait AUCUN Navigator.push :
// on importe seulement 'foundation' (ValueNotifier), pas 'material'.

import 'package:flutter/foundation.dart';

import '../models/diffusion.dart';
import '../models/emission.dart';
import '../services/diffusion_generator.dart';
import '../services/emission_service.dart';

class EmissionController {
  final EmissionService _service;
  final DiffusionGenerator _generateur;

  EmissionController({EmissionService? service, DiffusionGenerator? generateur})
      : _service = service ?? EmissionService(),
        _generateur = generateur ?? DiffusionGenerator();

  /// Liste privée de toutes les émissions chargées.
  List<Emission> _emissions = [];

  /// Diffusions déjà générées, par id d'émission : elles restent identiques
  /// si l'utilisateur revient plusieurs fois sur la même émission.
  final Map<String, List<Diffusion>> _diffusionsParEmission = {};

  /// Données observables par la vue.
  final ValueNotifier<List<Emission>> emissionsVisibles = ValueNotifier([]);
  final ValueNotifier<Set<String>> favoris = ValueNotifier(<String>{});

  /// Charge (ou recharge) les émissions depuis le modèle.
  void loadEmissions() {
    _emissions = _service.chargerEmissions();
    emissionsVisibles.value = List.unmodifiable(_emissions);
  }

  /// Retourne toutes les émissions chargées.
  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  /// Appelée quand l'utilisateur touche une émission.
  /// Prépare la navigation (génère ses diffusions) et retourne l'émission
  /// choisie ; c'est la vue qui fera ensuite le Navigator.push.
  Emission onEmissionSelected(Emission emission) {
    getDiffusions(emission);
    return emission;
  }

  /// Diffusions d'une émission (générées par le modèle, une seule fois).
  List<Diffusion> getDiffusions(Emission emission) {
    return _diffusionsParEmission.putIfAbsent(
      emission.id,
      () => _generateur.generer(nombre: 5),
    );
  }

  /// Ajoute ou retire une émission des favoris.
  void toggleFavori(Emission emission) {
    final nouveaux = Set<String>.from(favoris.value);
    if (!nouveaux.remove(emission.id)) nouveaux.add(emission.id);
    favoris.value = nouveaux; // nouvelle instance => la vue est notifiée
  }

  bool estFavori(Emission emission) => favoris.value.contains(emission.id);

  /// Filtre les émissions par nom ou chaîne (fonctionnalité bonus).
  void rechercher(String texte) {
    final requete = texte.trim().toLowerCase();
    emissionsVisibles.value = requete.isEmpty
        ? List.unmodifiable(_emissions)
        : _emissions
            .where((e) =>
                e.nom.toLowerCase().contains(requete) ||
                e.chaineRadio.toLowerCase().contains(requete))
            .toList();
  }

  /// Libère les notifiers quand le contrôleur n'est plus utilisé.
  void dispose() {
    emissionsVisibles.dispose();
    favoris.dispose();
  }
}
