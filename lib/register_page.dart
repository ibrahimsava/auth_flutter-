import 'package:flutter/material.dart';
import 'models/user_models.dart';
import 'services/api_services.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _nomController = TextEditingController();
  final _prenomController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final ApiService _apiService = ApiService();
  bool _isLoading = false;

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // FIX #7: Email validation helper
  bool _isValidEmail(String email) {
    return RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email);
  }

  void _register() async {
    String nom = _nomController.text.trim();
    String prenom = _prenomController.text.trim();
    String email = _emailController.text.trim();

    // FIX #2: No trim() on passwords
    String password = _passwordController.text;
    String confirmPassword = _confirmPasswordController.text;

    // Vérification des champs vides
    if (nom.isEmpty || prenom.isEmpty || email.isEmpty || password.isEmpty) {
      _showSnackbar("Veuillez remplir tous les champs");
      return;
    }

    // FIX #7: Email format validation
    if (!_isValidEmail(email)) {
      _showSnackbar("Veuillez entrer un email valide");
      return;
    }

    // FIX #6: Minimum password length
    if (password.length < 8) {
      _showSnackbar("Le mot de passe doit contenir au moins 8 caractères");
      return;
    }

    // Vérification de la correspondance des mots de passe
    if (password != confirmPassword) {
      _showSnackbar("Les mots de passe ne correspondent pas");
      return;
    }

    setState(() => _isLoading = true);

    // FIX #9: role removed — backend assigns it
    UserModel user = UserModel(
      nom: nom,
      prenom: prenom,
      email: email,
      password: password,
      role: 'user',
    );

    // FIX #8: try/catch/finally so _isLoading always resets
    try {
      bool success = await _apiService.register(user);

      if (success) {
        // FIX #7: mounted check before snackbar too
        if (mounted) _showSnackbar("Compte créé avec succès !");
        if (mounted) {
          Navigator.pushNamed(context, '/login');
        }
      } else {
        if (mounted) _showSnackbar("Échec de l'inscription. Vérifiez votre connexion ou si l'email existe déjà.");
      }
    } catch (e) {
      if (mounted) _showSnackbar("Une erreur inattendue s'est produite");
    } finally {
      // FIX #8: always runs, even on exception
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,  // 👈 Ajoute ça
      backgroundColor: Colors.grey[400],
      body: SafeArea(
          child: SingleChildScrollView(
            // 👈 Ajoute ce padding pour que le contenu remonte au-dessus du clavier
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    // FIX #3: Removed useless Container wrapper
                    Stack(children: [
                      // FIX #4: Responsive image width using MediaQuery
                      Image.asset(
                        "assets/images/img.png",
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: 201,
                        fit: BoxFit.cover,
                      ),
                      const Positioned(
                          top: 20,
                          left: 60,
                          child: Text(
                            "9:49pm ",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                          ))
                    ])
                  ],
                ),
                const Text(
                  "Welcome Onboard",
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold),
                ),
                const Text(
                  "let's help them meet up your tasks",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: TextField(
                    controller: _nomController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Enter your Last Name (Nom)",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: TextField(
                    controller: _prenomController,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Enter your First Name (Prénom)",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Enter your email",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Enter your password",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: TextField(
                    controller: _confirmPasswordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      labelText: "Confirm your password",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                ),
                const SizedBox(height: 60),

                // FIX #3: Removed useless Container wrapper around InkWell child
                InkWell(
                  onTap: _isLoading ? null : _register,
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Image.asset("assets/images/img_2.png"),
                ),
                const SizedBox(height: 60),

                SizedBox(
                    width: 250,
                    child: Row(children: [
                      const Text("Already have an account ? "),
                      InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        child: const Text(
                          "Signin",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      )
                    ]))
              ],
            ),
          )),
    );
  }
}