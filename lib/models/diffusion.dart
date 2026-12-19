// MODÈLE — Diffusion
// Une diffusion (un épisode) d'une émission : numéro, date et durée.
// La mise en forme lisible (date, durée) est une règle métier : elle est ici,
// pas dans les widgets.

class Diffusion {
  final int numero;
  final DateTime date;
  final Duration duree;

  Diffusion({required this.numero, required this.date, required this.duree}) {
    if (numero <= 0) {
      throw ArgumentError('Le numéro de diffusion doit être positif.');
    }
    if (duree.inMinutes <= 0) {
      throw ArgumentError('La durée doit être strictement positive.');
    }
  }

  static String _deuxChiffres(int n) => n.toString().padLeft(2, '0');

  /// Date au format jj/mm/aaaa (ex. 28/09/2026).
  String get dateFormatee =>
      '${_deuxChiffres(date.day)}/${_deuxChiffres(date.month)}/${date.year}';

  /// Durée lisible : « 45 min » ou « 1 h 05 ».
  String get dureeFormatee {
    final minutes = duree.inMinutes;
    if (minutes < 60) return '$minutes min';
    return '${minutes ~/ 60} h ${_deuxChiffres(minutes % 60)}';
  }

  /// Libellé affiché dans la liste (ex. « Diffusion 3 »).
  String get libelle => 'Diffusion $numero';
}
