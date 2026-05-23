class UserModel {
  final int? id; // L'ID est généré par Spring Boot, il peut être nul au départ
  final String nom;
  final String prenom;
  final String email;
  final String password;
  final String role;

  UserModel({
    this.id,
    required this.nom,
    required this.prenom,
    required this.email,
    required this.password,
    required this.role,
  });

  // 1. Convertit l'objet Flutter en Map/JSON pour Spring Boot (POST)
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'nom': nom,
      'prenom': prenom,
      'email': email,
      'password': password,
      'role': role,
    };
  }

  // 2. Reçoit le JSON de Spring Boot et crée un objet UserModel utilisable dans Flutter
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      nom: json['nom'] as String? ?? '',
      prenom: json['prenom'] as String? ?? '',
      email: json['email'] as String? ?? '',
      password: json['password'] as String? ?? '', // Souvent vide par sécurité selon votre backend
      role: json['role'] as String? ?? 'USER',
    );
  }
}
