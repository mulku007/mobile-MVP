import 'package:mvp_blg_app/models/agr.dart';

import '../services/agr_service.dart';

abstract class AgrListViewContract {
  void onLoadSuccess(List<Agr> agrs);
  void onLoadError(String message);
}

class AgrPresenter {
  final AgrListViewContract view;
  final AgrService _agrService = AgrService();

  AgrPresenter(this.view);

  void loadAgrsByPromoteur(int promoteurId) async {
    try {
      final agrs = await _agrService.getAgrsByPromoteur(promoteurId);
      view.onLoadSuccess(agrs);
    } catch (e) {
      view.onLoadError(e.toString());
    }
  }

  void deleteAgr(int agrId, int promoteurId) async {
    try {
      await _agrService.deleteAgr(agrId);
      loadAgrsByPromoteur(promoteurId);
    } catch (e) {
      view.onLoadError(e.toString());
    }
  }
}
