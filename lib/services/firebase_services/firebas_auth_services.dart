import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../view/screens/main_screen/bottom_nav_home.dart';

class FirebaseAuthServices{
  signupWithEmailAndPassword({
    required String name,
    required String emailAddress,
    required String password,
})async{try {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailAddress,
      password: password,
    );
    String uid=credential.user!.uid;
    FirebaseFirestore.instance.collection('users').doc(uid).set({
      'uid':uid,
      'name':name,
      'email':emailAddress,
      'createdAt':FieldValue.serverTimestamp(),

    });
    return credential;
  } on FirebaseAuthException catch (e) {
    if (e.code == 'weak-password') {
      print('The password provided is too weak.');
    } else if (e.code == 'email-already-in-use') {
      print('The account already exists for that email.');
    }
  } catch (e) {
    print(e);
  }}

  loginWithEmailAndPassword({
    required String emailAddress,
    required String password,
  required BuildContext context})async{try {
final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
email: emailAddress,
password: password
);
Navigator.push(context, MaterialPageRoute(builder: (context) => BottomNavHome()),);
} on FirebaseAuthException catch (e) {
if (e.code == 'user-not-found') {
print('No user found for that email.');
} else if (e.code == 'wrong-password') {
print('Wrong password provided for that user.');
}
}}
}