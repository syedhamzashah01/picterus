import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Signup
  Future<UserModel?> signUp(String name, String email, String password) async {
    UserCredential userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    UserModel user = UserModel(
      uid: userCred.user!.uid,
      name: name,
      email: email,
    );

    await _firestore.collection('users').doc(user.uid).set(user.toMap());
    return user;
  }

  // Login
  Future<UserModel?> login(String email, String password) async {
    UserCredential userCred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    DocumentSnapshot doc = await _firestore
        .collection('users')
        .doc(userCred.user!.uid)
        .get();

    return UserModel.fromMap(doc.data() as Map<String, dynamic>);
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
  }

  // Current user
  User? get currentUser => _auth.currentUser;
}
