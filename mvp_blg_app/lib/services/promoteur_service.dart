import 'package:mvp_blg_app/models/new_promoteur.dart';

class PromoteurService {
  static final List<PromoteurAdd> _promoteurs = [];
  // ignore: unused_field
  //static int _idCounter = 1;

  Future<void> addPromoteur(PromoteurAdd promoteur) async {
    // Simuler un delay de base de données
    await Future.delayed(Duration(milliseconds: 300));

    _promoteurs.add(promoteur);
  }

  Future<void> updatePromoteur(PromoteurAdd promoteur) async {
    await Future.delayed(Duration(milliseconds: 300));

    final index = _promoteurs.indexWhere((p) => p.id == promoteur.id);
    if (index != -1) {
      _promoteurs[index] = promoteur;
    } else {
      throw Exception("Promoteur introuvable");
    }
  }

  // Facultatif : pour déboguer ou voir les promoteurs
  List<PromoteurAdd> getPromoteurs() => _promoteurs;
}
