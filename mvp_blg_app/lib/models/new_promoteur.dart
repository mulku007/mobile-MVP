class PromoteurAdd {
  final int? id;
  final String nom;
  final String prenom;
  final String email;
  final String telephone;

  PromoteurAdd({
    this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.telephone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'telephone': telephone,
    };
  }

  factory PromoteurAdd.fromMap(Map<String, dynamic> map) {
    return PromoteurAdd(
      id: map['id'],
      nom: map['nom'],
      prenom: map['prenom'],
      email: map['email'],
      telephone: map['telephone'],
    );
  }
}
