import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picterus/widgets/Button.dart';
import '../../routes/app-routes.dart' show AppRoutes;
import '../../viewmodel/auth/auth_viewmodel.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final _controller = Get.put(AuthViewModel());
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100),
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
              const SizedBox(height: 70),
              const Text(
                "Register your account",
                style: TextStyle(
                  color: Color(0xFF241B5A),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Name Field
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Email Field
              TextField(
                controller: emailCtrl,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 20),

              // 🔹 Password Field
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

              // 🔹 Signup Button
              Obx(() => _controller.isLoading.value
                  ? CircularProgressIndicator()
                  : SocialCardButton(
                
                onPressed: () {
                  if (nameCtrl.text.isEmpty ||
                      emailCtrl.text.isEmpty ||
                      passCtrl.text.isEmpty) {
                    Get.snackbar("Error", "All fields are required");
                    return;
                  }
                  _controller.signUp(
                    nameCtrl.text.trim(),
                    emailCtrl.text.trim(),
                    passCtrl.text.trim(),

                  );
                  _controller.isLoading.value = false;
                  Get.offNamed(AppRoutes.login);

                },
                buttoncolor: Color(0xFF0E9B96),
                child: const Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 16,color: Colors.white, letterSpacing: 1.0),
                ),
              )),
              const SizedBox(height: 20),

              // 🔹 Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account?",
                    style: TextStyle(color: Colors.black),
                  ),
                  SizedBox(width: 5,),
                  InkWell(
                    onTap: () {
                      Get.toNamed('/login');
                    },
                    child: Text("Login", style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
