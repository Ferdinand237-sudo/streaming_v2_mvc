// VUE — DetailPage
// Reçoit une Emission et ses diffusions DÉJÀ générées (par le modèle via
// le contrôleur) : elle se contente de les afficher.

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../models/diffusion.dart';
import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;
  final ValueListenable<Set<String>> favoris; // observé pour le cœur
  final VoidCallback onToggleFavori; // remonté au contrôleur

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
    required this.favoris,
    required this.onToggleFavori,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // l'image passe sous l'AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          // Le cœur se met à jour quand les favoris changent.
          ValueListenableBuilder<Set<String>>(
            valueListenable: favoris,
            builder: (context, ids, _) => IconButton(
              icon: Icon(ids.contains(emission.id)
                  ? Icons.favorite
                  : Icons.favorite_border),
              onPressed: onToggleFavori,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: emission.id,
            child: Image.asset(
              emission.cheminImage,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // Bandeau violet : nom + chaîne.
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emission.nom,
                    style: const TextStyle(color: Colors.white, fontSize: 24)),
                Text(emission.chaineRadio,
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 13)),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              itemCount: diffusions.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final d = diffusions[index];
                return ListTile(
                  leading: IconButton(
                    icon: const Icon(Icons.volume_up),
                    onPressed: () {},
                  ),
                  title: Text(d.libelle),
                  subtitle: Text('Date : ${d.dateFormatee}'),
                  trailing: Text(d.dureeFormatee,
                      style: TextStyle(color: Colors.grey[700])),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
