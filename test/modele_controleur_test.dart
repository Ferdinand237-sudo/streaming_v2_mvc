// Tests unitaires du MODÈLE et du CONTRÔLEUR : aucun widget n'est nécessaire,
// c'est justement l'intérêt de la séparation MVC.
// Lancer avec : flutter test

import 'package:flutter_test/flutter_test.dart';
import 'package:streaming_v2_mvc/controllers/emission_controller.dart';
import 'package:streaming_v2_mvc/models/diffusion.dart';
import 'package:streaming_v2_mvc/models/emission.dart';
import 'package:streaming_v2_mvc/services/diffusion_generator.dart';

void main() {
  group('Modèle', () {
    test('Emission refuse un nom vide', () {
      expect(
        () => Emission(id: 'x', nom: '  ', chaineRadio: 'Radio 1', cheminImage: ''),
        throwsArgumentError,
      );
    });

    test('Diffusion formate la date et la durée', () {
      final d = Diffusion(
        numero: 2,
        date: DateTime(2026, 9, 3),
        duree: const Duration(minutes: 65),
      );
      expect(d.dateFormatee, '03/09/2026');
      expect(d.dureeFormatee, '1 h 05');
      expect(d.libelle, 'Diffusion 2');
    });

    test('Le générateur produit 5 diffusions triées (plus récente en premier)', () {
      final gen = DiffusionGenerator(seed: 42, maintenant: () => DateTime(2026, 12, 1));
      final liste = gen.generer(nombre: 5);
      expect(liste.length, 5);
      for (var i = 0; i < liste.length - 1; i++) {
        expect(liste[i].date.isAfter(liste[i + 1].date) || liste[i].date == liste[i + 1].date, isTrue);
      }
    });
  });

  group('Contrôleur', () {
    late EmissionController controller;

    setUp(() {
      controller = EmissionController(generateur: DiffusionGenerator(seed: 1));
      controller.loadEmissions();
    });

    test('loadEmissions charge les 6 émissions', () {
      expect(controller.getEmissions().length, 6);
      expect(controller.emissionsVisibles.value.length, 6);
    });

    test('onEmissionSelected retourne l\'émission choisie', () {
      final e = controller.getEmissions().first;
      expect(controller.onEmissionSelected(e), e);
    });

    test('Les diffusions restent identiques pour une même émission', () {
      final e = controller.getEmissions().first;
      expect(identical(controller.getDiffusions(e), controller.getDiffusions(e)), isTrue);
    });

    test('toggleFavori ajoute puis retire', () {
      final e = controller.getEmissions().first;
      controller.toggleFavori(e);
      expect(controller.estFavori(e), isTrue);
      controller.toggleFavori(e);
      expect(controller.estFavori(e), isFalse);
    });

    test('rechercher filtre par nom ou chaîne', () {
      controller.rechercher('radio 4');
      expect(controller.emissionsVisibles.value.length, 2);
      controller.rechercher('');
      expect(controller.emissionsVisibles.value.length, 6);
    });
  });
}
