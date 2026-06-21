class Mouvement {
  final int id;
  final String produitNom;
  final String agentNom;
  final String type;
  final String description;
  final String dateMouvement;

  Mouvement({
    required this.id,
    required this.produitNom,
    required this.agentNom,
    required this.type,
    required this.description,
    required this.dateMouvement,
  });

  factory Mouvement.fromJson(Map<String, dynamic> json) => Mouvement(
    id: json['id_mouvement'] ?? 0,
    produitNom: json['nom_produit'] ?? '',
    agentNom: '${json['prenom'] ?? ''} ${json['nom'] ?? ''}',
    type: json['type_mouvement'] ?? '',
    description: json['num_lot'] ?? '',
    dateMouvement: json['date_mouvement']?.toString().substring(0, 10) ?? '',
  );
}