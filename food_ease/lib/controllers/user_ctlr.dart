import 'package:food_ease/api/app.dart';
import '../models/user_model.dart';

class UserController {
  final ApiService _apiService = ApiService();

  /// 🔹 Inscription d'un utilisateur
  Future<MyUser?> registerUser({
    required String firstname,
    required String lastname,
    required String email,
    required String password,
  }) async {
    try {
      final user = MyUser(
        firstname: firstname,
        lastname: lastname,
        email: email,
        password: password,
      );

      final newUser = await _apiService.register(user);
      return newUser;
    } catch (e) {
      print("Erreur lors de l'inscription : $e");
      return null;
    }
  }

  /// 🔹 Connexion d'un utilisateur
  Future<Map<String, dynamic>?> loginUser({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.login(email, password);
      return response;
    } catch (e) {
      print("Erreur lors de la connexion : $e");
      return null;
    }
  }
}
