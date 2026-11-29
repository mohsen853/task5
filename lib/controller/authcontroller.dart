import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task5/model/usermodel.dart';

class AuthController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserModel?> signUp(String email, String password, {bool isAdmin = false}) async {
    try {
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCredential.user!.uid;

      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'email': email,
        'isAdmin': isAdmin,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return UserModel(uid: uid, email: email, isAdmin: isAdmin);
    } catch (e) {
      throw Exception("SignUp failed: $e");
    }
  }

 Future<bool> login(String email, String password) async {
  try {
    UserCredential userCredential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    DocumentSnapshot userDoc =
        await _firestore.collection('users').doc(userCredential.user!.uid).get();

    bool isAdmin = userDoc['isAdmin'] ?? false;
    return isAdmin;
  } catch (e) {
    throw Exception("Login failed: $e");
  }
}

  Future<void> logout() async {
    await _auth.signOut();
  }
}