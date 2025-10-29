import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  // Pour émulateur Android
  final String baseUrl = "http://10.0.2.2:3000/auth";

  // Pour émulateur iOS
  // final String baseUrl = "http://localhost:3000/auth";

  // Pour appareil physique (remplacez par l'IP de votre machine)
  // final String baseUrl = "http://192.168.1.XX:3000/auth";

  Future<MyUser?> register(MyUser user) async {
    final url = Uri.parse("$baseUrl/sign-up");

    try {
      print("📤 Envoi de la requête d'inscription à: $url");
      print("📦 Données envoyées: ${user.toJson()}");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(user.toJson()),
      );

      print("📥 Réponse reçue - Status: ${response.statusCode}");
      print("📥 Body: ${response.body}");

      if (response.statusCode == 201 || response.statusCode == 200) {
        final responseData = jsonDecode(response.body);
        print("✅ Inscription réussie: $responseData");
        return MyUser.fromJson(responseData);
      } else {
        print("❌ Erreur ${response.statusCode}: ${response.body}");
        return null;
      }
    } catch (e) {
      print("❌ Erreur réseau: $e");
      return null;
    }
  }

  Future<Map<String, dynamic>?> login(String email, String password) async {
    final url = Uri.parse("$baseUrl/login");

    try {
      print("📤 Envoi de la requête de connexion à: $url");

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      print("📥 Réponse reçue - Status: ${response.statusCode}");
      print("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print("❌ Erreur ${response.statusCode}: ${response.body}");
        return null;
      }
    } catch (e) {
      print("❌ Erreur réseau: $e");
      return null;
    }
  }
}
