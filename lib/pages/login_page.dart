
import 'package:flutter/material.dart';

import 'dashboard_page.dart';

import 'register_page.dart';

import "auth_service.dart";



class LoginPage extends StatelessWidget {

  final emailCtrl = TextEditingController();

  final passCtrl = TextEditingController();



  LoginPage({Key? key}) : super(key: key);



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.white,

      body: SingleChildScrollView(

        child: Column(

          children: [

            // Header stylé avec une couleur institutionnelle

            Container(

              height: 250,

              width: double.infinity,

              decoration: const BoxDecoration(

                color: Color(0xFF1B5E20), // Vert foncé institutionnel

                borderRadius: BorderRadius.only(

                  bottomLeft: Radius.circular(60),

                ),

              ),

              child: Column(

                mainAxisAlignment: MainAxisAlignment.center,

                children: const [

                  Icon(Icons.account_balance, size: 80, color: Colors.white),

                  SizedBox(height: 10),

                  Text(

                    "Mairie de Congo",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 24,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  Text(

                    "Espace Administratif",

                    style: TextStyle(color: Colors.white70, fontSize: 16),

                  ),

                ],

              ),

            ),



            Padding(

              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Text(

                    "Bienvenue",

                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),

                  ),

                  const SizedBox(height: 10),

                  Text(

                    "Connectez-vous pour accéder à vos services",

                    style: TextStyle(color: Colors.grey[600]),

                  ),

                  const SizedBox(height: 40),



                  // Champ Email

                  _buildTextField(

                    controller: emailCtrl,

                    label: "Email professionnel",

                    icon: Icons.email_outlined,

                  ),

                  const SizedBox(height: 20),



                  // Champ Mot de passe

                  _buildTextField(

                    controller: passCtrl,

                    label: "Mot de passe",

                    icon: Icons.lock_outline,

                    isPassword: true,

                  ),



                  const SizedBox(height: 40),



                  // Bouton Connexion

                  SizedBox(

                    width: double.infinity,

                    height: 55,

                    child: ElevatedButton(

                      onPressed: () {

                        if (AuthService.login(emailCtrl.text, passCtrl.text)) {

                          Navigator.pushReplacement(

                            context,

                            MaterialPageRoute(builder: (_) => DashboardPage()),

                          );

                        } else {

                          ScaffoldMessenger.of(context).showSnackBar(

                            const SnackBar(content: Text("Identifiants incorrects")),

                          );

                        }

                      },

                      style: ElevatedButton.styleFrom(

                        backgroundColor: const Color(0xFF1B5E20),

                        shape: RoundedRectangleBorder(

                          borderRadius: BorderRadius.circular(15),

                        ),

                        elevation: 5,

                      ),

                      child: const Text(

                        "SE CONNECTER",

                        style: TextStyle(

                            fontSize: 16,

                            fontWeight: FontWeight.bold,

                            color: Colors.white),

                      ),

                    ),

                  ),



                  const SizedBox(height: 20),



                  // Lien inscription

                  Center(

                    child: TextButton(

                      onPressed: () {

                        Navigator.push(

                          context,

                          MaterialPageRoute(builder: (_) => RegisterPage()),

                        );

                      },

                      child: Text(

                        "Inscription(validation mairie)",

                        style: TextStyle(

                          color: Colors.grey[700],

                          decoration: TextDecoration.underline,

                        ),

                      ),

                    ),

                  ),

                ],

              ),

            ),

          ],

        ),

      ),

    );

  }



  // Widget d'aide pour construire les champs de texte proprement

  Widget _buildTextField({

    required TextEditingController controller,

    required String label,

    required IconData icon,

    bool isPassword = false,

  }) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.grey[100],

        borderRadius: BorderRadius.circular(15),

      ),

      child: TextField(

        controller: controller,

        obscureText: isPassword,

        decoration: InputDecoration(

          labelText: label,

          prefixIcon: Icon(icon, color: const Color(0xFF1B5E20)),

          border: InputBorder.none,

          contentPadding: const EdgeInsets.symmetric(vertical: 15),

        ),

      ),

    );

  }

}

