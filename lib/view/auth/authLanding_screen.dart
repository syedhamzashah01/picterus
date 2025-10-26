import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:picterus/routes/app-routes.dart';
import '';
import '../../widgets/Button.dart' show SocialCardButton;



class AuthLandingScreen extends StatelessWidget {
  const AuthLandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    // use available height to scale spacing
    final height = mq.size.height;
    final width = mq.size.width;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // so smaller devices can scroll
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.08),
            child: Column(
              children: [
                SizedBox(height: height * 0.10),


                Center(
                  child: SizedBox(
                    height: height * 0.38,
                    child: Image.asset(
                      'assets/screenspic/nurse.png',
                      fit: BoxFit.contain,

                    ),
                  ),
                ),

                SizedBox(height: height * 0.06),

                // Two side-by-side teal buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _TealButton(
                      text: 'LOGIN',
                      onPressed: () {
                        // TODO: navigate to login
                        Get.toNamed(AppRoutes.login);
                      },
                    ),
                    SizedBox(width: 28),
                    _TealButton(

                      text: 'REGISTER',
                      onPressed: () {
                        // TODO: navigate to register
                        Get.toNamed(AppRoutes.signup);
                      },
                    ),
                  ],
                ),


                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Column(
                    children: [


                      SizedBox(height: height * 0.03),

                      // Google continue button (full-width)
                      SocialCardButton(
                        buttoncolor: Colors.white,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset('assets/buttonlogo/google.png'),
                            const SizedBox(width: 12),
                            const Text(
                              'Continue with Google',
                              style: TextStyle(fontSize: 16, color: Colors.black),
                            ),
                          ],
                        ),
                        onPressed: () {
                          // TODO: sign in with google
                        },
                      ),

                      SizedBox(height: 18),

                      // Apple continue button (full-width)
                      SocialCardButton(
                        buttoncolor: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: Row(

                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset('assets/buttonlogo/apple.png'),
                              const SizedBox(width: 12),
                              const Text(
                                'Continue with Apple',
                                style: TextStyle(fontSize: 16,color: Colors.black),
                              ),
                            ],
                          ),
                        ),
                        onPressed: () {
                          // TODO: sign in with apple
                        },
                      ),

                      SizedBox(height: height * 0.06),
                    ],
                  ),
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// teal rectangular button used for LOGIN / REGISTER
class _TealButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const _TealButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

      style: ElevatedButton.styleFrom(

        backgroundColor: const Color(0xFF0E9B96), // teal color
        elevation: 5,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        shadowColor: Colors.black,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: const TextStyle(letterSpacing: 1.0 , color: Colors.white),
      ),
    );
  }
}

