// Test de widget : l'écran principal affiche le titre et les émissions,
// et un appui ouvre la page de détail.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:streaming_v2_mvc/controllers/emission_controller.dart';
import 'package:streaming_v2_mvc/main.dart';

void main() {
  testWidgets('Accueil puis navigation vers le détail', (tester) async {
    final controller = EmissionController();
    await tester.pumpWidget(MonApplication(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('Vos émissions en streaming'), findsOneWidget);
    expect(find.text('Documentaires'), findsOneWidget);

    await tester.tap(find.text('Documentaires'));
    await tester.pumpAndSettle();

    // La liste est paresseuse : vérifier le dernier élément après défilement.
    await tester.scrollUntilVisible(
      find.text('Diffusion 5'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Diffusion 5'), findsOneWidget);
    expect(controller.getDiffusions(controller.getEmissions().first), hasLength(5));
  });
}
