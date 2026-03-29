class Promoteur {
  final int? id;
  final String nom;
  final String email;
  final String motDePasse;

  Promoteur({
    this.id,
    required this.nom,
    required this.email,
    required this.motDePasse,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'nom': nom, 'email': email, 'motDePasse': motDePasse};
  }

  factory Promoteur.fromMap(Map<String, dynamic> map) {
    return Promoteur(
      id: map['id'],
      nom: map['nom'],
      email: map['email'],
      motDePasse: map['motDePasse'],
    );
  }
}
