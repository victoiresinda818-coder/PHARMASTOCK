class Produit {
  final int id;
  final String nom;
  final String dosage;
  final String numeroLot;
  final String? dateFabrication;
  final String? datePeremption;
  final int quantite;
  final String zone;
  final String temperature;
  final String statut;

  Produit({
    required this.id,
    required this.nom,
    required this.dosage,
    required this.numeroLot,
    this.dateFabrication,
    this.datePeremption,
    required this.quantite,
    required this.zone,
    required this.temperature,
    required this.statut,
  });

  factory Produit.fromJson(Map<String, dynamic> json) => Produit(
    id: json['id_produit'] ?? 0,
    nom: json['nom_produit'] ?? '',
    dosage: json['dosage'] ?? '',
    numeroLot: json['num_lot'] ?? '',
    dateFabrication: json['date_fabrication'],
    datePeremption: json['date_peremption'],
    quantite: json['quantite'] ?? 0,
    zone: json['nom_zone'] ?? '',
    temperature: json['temperature'] ?? 'ambiante',
    statut: _getStatut(json),
  );

  static String _getStatut(Map<String, dynamic> json) {
    final quantite = json['quantite'] ?? 0;
    if (quantite == 0) return 'rupture';
    final peremption = json['date_peremption'];
    if (peremption == null) return 'conforme';
    final date = DateTime.tryParse(peremption.toString());
    if (date == null) return 'conforme';
    final now = DateTime.now();
    final diff = date.difference(now).inDays;
    if (diff < 0) return 'perime';
    if (diff < 90) return 'perime_bientot';
    return 'conforme';
  }
}