import '../models/promoteur.dart';
import '../services/auth_service.dart';

abstract class RegisterViewContract {
  void onRegisterSuccess();
  void onRegisterError(String message);
}

class RegisterPresenter {
  final RegisterViewContract view;
  final AuthService _authService = AuthService();

  RegisterPresenter(this.view);

  void register(String nom, String email, String motDePasse) async {
    try {
      final promoteur = Promoteur(
        nom: nom,
        email: email,
        motDePasse: motDePasse,
      );
      await _authService.register(promoteur);
      view.onRegisterSuccess();
    } catch (e) {
      view.onRegisterError(e.toString());
    }
  }
}
