import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picterus/routes/app-routes.dart';
import 'package:picterus/widgets/Button.dart';

import '../../viewmodel/auth/auth_viewmodel.dart';

class LoginScreen extends StatelessWidget {
  final _controller = Get.put(AuthViewModel());
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Expanded(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 45),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                SizedBox(height: 150,),
                  Container(
                  height: 150,
                  width: 150,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: AssetImage('assets/logo/m.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(height: 70),
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: passCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 20),
                Obx(
                      () => _controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : SocialCardButton(
                    buttoncolor: const Color(0xFF0E9B96),
                    onPressed: () async {
                      final email = emailCtrl.text.trim();
                      final password = passCtrl.text.trim();

                      if (email.isEmpty || password.isEmpty) {
                        Get.snackbar(
                          "Error",
                          "Please enter both email and password",
                          backgroundColor: Colors.redAccent,
                          colorText: Colors.white,
                        );
                        return;
                      }

                      try {
                        _controller.isLoading.value = true;

                        // 🔹 Attempt login with Firebase Auth
                        await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: email,
                          password: password,
                        );


                        Get.offAllNamed(AppRoutes.check);

                      } on FirebaseAuthException catch (e) {
                        String errorMessage = "Login failed";

                        if (e.code == 'user-not-found') {
                          errorMessage = "No account found with this email.";
                        } else if (e.code == 'wrong-password') {
                          errorMessage = "Incorrect password.";
                        }


                        Get.snackbar(
                          "Error",
                          errorMessage,
                          backgroundColor: Colors.transparent,
                          colorText: Colors.black,
                        );
                      } finally {
                        _controller.isLoading.value = false;
                      }
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.white,
                        letterSpacing: 1.0,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 30,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: TextStyle(color: Colors.black),
                    ),
                    SizedBox(width: 5,),
                    InkWell(
                      onTap: () {
                        Get.toNamed('/signup');
                      },
                      child: Text("Signup", style: TextStyle(color: Colors.black)),
                    ),
                  ],

                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
