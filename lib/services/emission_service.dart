// MODÈLE (source de données) — fournit la liste des émissions.
// Ici les données sont simulées (mock). Pour passer à une vraie API REST,
// seule cette classe changerait : le contrôleur et les vues restent identiques.

import '../models/emission.dart';

class EmissionService {
  /// Données brutes, au format qu'une API pourrait renvoyer (JSON).
  static const List<Map<String, dynamic>> _donnees = [
    {'id': 'documentaires', 'nom': 'Documentaires', 'chaineRadio': 'Radio 4', 'cheminImage': 'assets/images/documentaires.jpg', 'categorie': 'Culture'},
    {'id': 'mode', 'nom': 'Tendances Mode', 'chaineRadio': 'Radio 3', 'cheminImage': 'assets/images/mode.jpg', 'categorie': 'Lifestyle'},
    {'id': 'enquetes', 'nom': 'Enquêtes Criminelles', 'chaineRadio': 'Radio 2', 'cheminImage': 'assets/images/enquetes.jpg', 'categorie': 'Société'},
    {'id': 'foot', 'nom': 'Match de Foot', 'chaineRadio': 'Radio 5', 'cheminImage': 'assets/images/foot.jpg', 'categorie': 'Sport'},
    {'id': 'meteo', 'nom': 'Streaming Météo', 'chaineRadio': 'Radio 1', 'cheminImage': 'assets/images/meteo.jpg', 'categorie': 'Info'},
    {'id': 'news', 'nom': 'Que des news', 'chaineRadio': 'Radio 4', 'cheminImage': 'assets/images/news.jpg', 'categorie': 'Info'},
  ];

  /// Retourne la liste des émissions (convertie en objets du modèle).
  List<Emission> chargerEmissions() =>
      _donnees.map((m) => Emission.fromMap(m)).toList();
}
