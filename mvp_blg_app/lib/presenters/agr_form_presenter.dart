import '../models/agr.dart';
import '../services/agr_service.dart';

abstract class AgrFormViewContract {
  void onSaveSuccess();
  void onSaveError(String message);
}

class AgrFormPresenter {
  final AgrFormViewContract view;
  final AgrService _agrService = AgrService();

  AgrFormPresenter(this.view);

  void addAgr(Agr agr) async {
    try {
      await _agrService.insertAgr(agr);
      view.onSaveSuccess();
    } catch (e) {
      view.onSaveError(e.toString());
    }
  }

  void updateAgr(Agr agr) async {
    try {
      await _agrService.updateAgr(agr);
      view.onSaveSuccess();
    } catch (e) {
      view.onSaveError(e.toString());
    }
  }
}
