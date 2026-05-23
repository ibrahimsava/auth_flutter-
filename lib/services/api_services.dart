import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_models.dart';


class ApiService {
  // Adresse IP de l'émulateur Android pour pointer sur le localhost de votre PC
  final String baseUrl = "http://10.0.2.2:8080/api";

  // Configuration des en-têtes HTTP pour Spring Boot
  final Map<String, String> _headers = {
    "Content-Type": "application/json",
    "Accept": "application/json",
  };

  /// 1. FONCTION D'INSCRIPTION
  /// Envoie l'utilisateur complet au endpoint /register
  Future<bool> register(UserModel user) async {
    final url = Uri.parse('$baseUrl/register');

    try {
      final response = await http.post(
        url,
        headers: _headers,
        body: jsonEncode(user.toJson()),
      );

      // Spring Boot renvoie généralement 200 OK ou 201 Created si le compte est créé
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      } else {
        print("Erreur d'inscription du serveur (Code ${response.statusCode}): ${response.body}");
        return false;
      }
    } catch (e) {
      print("Erreur réseau / connexion lors de l'inscription : $e");
      return false;
    }
  }

  /// 2. FONCTION DE CONNEXION
  /// Envoie l'email et le password sous forme de JSON au endpoint /login
  /// Renvoie l'objet [UserModel] complet si succès, ou [null] si échec
  Future<UserModel?> login(String email, String password) async {
    final url = Uri.parse('$baseUrl/login');

    try {
      final response = await http.post(
        url,
        headers: _headers,
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      // Si Spring Boot valide les identifiants (Code 200 OK)
      if (response.statusCode == 200) {
        // Si votre Spring Boot renvoie juste un booléen "true", décommentez la ligne suivante :
        // if (jsonDecode(response.body) == true) return UserModel(nom: '', prenom: '', email: email, password: '', role: '');

        // Si votre Spring Boot renvoie l'objet utilisateur au format JSON :
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return UserModel.fromJson(responseData);
      } else {
        print("Échec de la connexion (Code ${response.statusCode}): ${response.body}");
        return null;
      }
    } catch (e) {
      print("Erreur réseau / connexion lors du login : $e");
      return null;
    }
  }
}
