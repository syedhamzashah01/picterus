import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../routes/app-routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(seconds: 2)); // splash delay
    final user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      // user already logged in
      Get.offAllNamed(AppRoutes.lading);
    } else {
      // user not logged in
      Get.offAllNamed(AppRoutes.lading);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
   backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image(image:AssetImage('assets/logo/l.png') , height: 100,),
            SizedBox(height: 5,),

            Text('picterus' ,style: TextStyle(color: Colors.white , fontSize: 30),)
          ],
        ),
      ),
    );
  }
}
