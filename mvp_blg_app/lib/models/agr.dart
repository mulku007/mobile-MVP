class Agr {
  final int? id;
  final String nom;
  final String typeActivite;
  final String montantInvesti;
  final String description;
  final int promoteurId;

  Agr({
    this.id,
    required this.nom,
    required this.typeActivite,
    required this.montantInvesti,
    required this.description,
    required this.promoteurId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'typeActivite': typeActivite,
      'montantInvesti': montantInvesti,
      'description': description,
      'promoteurId': promoteurId,
    };
  }

  factory Agr.fromMap(Map<String, dynamic> map) {
    return Agr(
      id: map['id'],
      nom: map['nom'],
      typeActivite: map['typeActivite'],
      montantInvesti: map['montantInvesti'],
      description: map['description'],
      promoteurId: map['promoteurId'],
    );
  }
}
