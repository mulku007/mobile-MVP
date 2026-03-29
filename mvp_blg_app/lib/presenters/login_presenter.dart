import '../models/promoteur.dart';
import '../services/auth_service.dart';

abstract class LoginViewContract {
  void onLoginSuccess(Promoteur promoteur);
  void onLoginError(String message);
}

class LoginPresenter {
  final LoginViewContract view;
  final AuthService _authService = AuthService();

  LoginPresenter(this.view);

  void login(String email, String motDePasse) async {
    try {
      final promoteur = await _authService.login(email, motDePasse);
      if (promoteur != null) {
        view.onLoginSuccess(promoteur);
      } else {
        view.onLoginError('Identifiants invalides');
      }
    } catch (e) {
      view.onLoginError(e.toString());
    }
  }
}
