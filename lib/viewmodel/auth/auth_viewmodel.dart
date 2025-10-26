
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthViewModel extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  RxBool isLoading = false.obs;

  Future<void> signUp(String name, String email, String password) async {
    try {
      isLoading.value = true;

      // 🔹 Create user with Firebase Auth
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 🔹 Save user info in Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'uid': userCredential.user!.uid,
        'name': name,
        'email': email,
        'createdAt': DateTime.now(),
      });

      Get.snackbar("Success", "Account created successfully!");
      print("✅ User created and saved to Firestore");

    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        Get.snackbar("Error", "This email is already registered.");
      } else if (e.code == 'invalid-email') {
        Get.snackbar("Error", "Invalid email address.");
      } else if (e.code == 'weak-password') {
        Get.snackbar("Error", "Password should be at least 6 characters.");
      } else {
        Get.snackbar("Error", e.message ?? "Signup failed");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
