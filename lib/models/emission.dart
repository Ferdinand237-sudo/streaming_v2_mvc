// MODÈLE — Emission
// Classe de données pure : aucun import de Flutter (ni material, ni widgets).

/// Une émission de streaming (ex. « Documentaires » sur « Radio 4 »).
class Emission {
  final String id; // identifiant unique (sert aussi d'étiquette Hero)
  final String nom; // nom de l'émission
  final String chaineRadio; // chaîne qui la diffuse
  final String cheminImage; // chemin de l'image dans les assets
  final String categorie; // ex. Info, Sport, Culture

  Emission({
    required this.id,
    required this.nom,
    required this.chaineRadio,
    required this.cheminImage,
    this.categorie = 'Divers',
  }) {
    // Règles métier de validation : une émission doit être complète.
    if (id.trim().isEmpty) {
      throw ArgumentError("L'identifiant de l'émission est obligatoire.");
    }
    if (nom.trim().isEmpty) {
      throw ArgumentError("Le nom de l'émission est obligatoire.");
    }
    if (chaineRadio.trim().isEmpty) {
      throw ArgumentError('La chaîne radio est obligatoire.');
    }
  }

  /// Construit une émission à partir d'une Map (ex. JSON d'une API).
  factory Emission.fromMap(Map<String, dynamic> map) => Emission(
        id: map['id'] as String,
        nom: map['nom'] as String,
        chaineRadio: map['chaineRadio'] as String,
        cheminImage: map['cheminImage'] as String,
        categorie: (map['categorie'] as String?) ?? 'Divers',
      );

  /// Convertit l'émission en Map (ex. pour l'envoyer à une API).
  Map<String, dynamic> toMap() => {
        'id': id,
        'nom': nom,
        'chaineRadio': chaineRadio,
        'cheminImage': cheminImage,
        'categorie': categorie,
      };

  @override
  bool operator ==(Object other) => other is Emission && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
