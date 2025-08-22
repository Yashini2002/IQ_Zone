import 'dart:typed_data';
import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> signUpUser({
    required String email,
    required String password,
    required String name,
    Uint8List? profileImage,
  }) async {
    String res = "Some error occurred";

      try{
        if (email.isNotEmpty && password.isNotEmpty & name.isNotEmpty) {
        // Create user in Firebase Auth
        UserCredential credential = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        String? base64Image = profileImage != null ? base64Encode(profileImage) : null;


        // Store user data in Firestore
        await _firestore.collection('userData').doc(credential.user!.uid).set({
          'name': name,
          'uid': credential.user!.uid,
          'email': email,
          'score': 0,
          'photoBase64':base64Image,
        });

        res = "success";
      } else {
        res = "Please fill all the fields";
      }
      } catch (err) {
        return err.toString();
      }
      return res;
  }

  //for login user
  Future<String> loginUser({
    required String email,
    required String password,
  }) async {
    String res = "Some error occurred";

      try{
        if (email.isNotEmpty && password.isNotEmpty) {
        await _auth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        res = "success";
      } else {
        res = "Please fill all the fields";
      }
      } catch (err) {
        return err.toString();
      }
      return res;
  }
}
