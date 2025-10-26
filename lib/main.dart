import 'package:firebase_core/firebase_core.dart' show Firebase;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picterus/routes/app-routes.dart';

import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Picterus());
}

class Picterus extends StatelessWidget {
  const Picterus({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Picterus Jaundice',

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),


      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,


    );
  }
}
