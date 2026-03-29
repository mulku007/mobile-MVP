import 'package:mvp_blg_app/models/new_promoteur.dart';

import '../services/promoteur_service.dart';

abstract class PromoteurFormViewContract {
  void onSaveSuccess();
  void onSaveError(String message);
}

class PromoteurFormPresenter {
  final PromoteurFormViewContract _view;
  final PromoteurService _service = PromoteurService();

  PromoteurFormPresenter(this._view);

  void ajouterPromoteur(PromoteurAdd promoteur) async {
    try {
      await _service.addPromoteur(promoteur);
      _view.onSaveSuccess();
    } catch (e) {
      _view.onSaveError(e.toString());
    }
  }

  void modifierPromoteur(PromoteurAdd promoteur) async {
    try {
      await _service.updatePromoteur(promoteur);
      _view.onSaveSuccess();
    } catch (e) {
      _view.onSaveError(e.toString());
    }
  }
}
