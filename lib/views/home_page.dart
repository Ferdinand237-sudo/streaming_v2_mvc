// VUE — HomePage
// Écran principal : AppBar ambre, grille d'émissions, barre de navigation.
// Les données viennent du contrôleur (ValueListenableBuilder) ;
// la navigation (Navigator.push) est faite ici, dans la vue.

import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'grille_emissions.dart';

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // État purement visuel (pas métier) : onglet actif et mode recherche.
  int _indexSelectionne = 0;
  bool _rechercheOuverte = false;

  @override
  void initState() {
    super.initState();
    widget.controller.loadEmissions(); // on demande les données au contrôleur
  }

  /// Clic sur une émission : le contrôleur prépare, la vue navigue.
  void _ouvrirDetail(Emission emission) {
    final c = widget.controller;
    final choisie = c.onEmissionSelected(emission);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(
          emission: choisie,
          diffusions: c.getDiffusions(choisie),
          favoris: c.favoris,
          onToggleFavori: () => c.toggleFavori(choisie),
        ),
      ),
    );
  }

  void _basculerRecherche() {
    setState(() => _rechercheOuverte = !_rechercheOuverte);
    if (!_rechercheOuverte) widget.controller.rechercher('');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(_rechercheOuverte ? Icons.close : Icons.search),
          onPressed: _basculerRecherche,
        ),
        title: _rechercheOuverte
            ? TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Rechercher une émission…',
                  border: InputBorder.none,
                ),
                // La saisie est remontée au contrôleur, qui filtre.
                onChanged: widget.controller.rechercher,
              )
            : const Text(
                'Vos émissions en streaming',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      // La grille se reconstruit quand la liste observable change.
      body: ValueListenableBuilder<List<Emission>>(
        valueListenable: widget.controller.emissionsVisibles,
        builder: (context, emissions, _) => Center(
          child: GrilleEmissions(emissions: emissions, onTap: _ouvrirDetail),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexSelectionne,
        onTap: (i) => setState(() => _indexSelectionne = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
