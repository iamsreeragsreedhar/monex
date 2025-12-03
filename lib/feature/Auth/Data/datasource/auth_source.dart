import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:monex/feature/Auth/Data/model/login_model.dart';
import 'package:monex/feature/Auth/Data/model/signup_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_core/firebase_core.dart';

abstract class AuthSource {
  Future<void> signUp(Signupmodel model);
  Future<UserModel> Login(LoginModel loginmodel);
  Future<void> Resetpassword(String email);
  Future GoogleSignin();
}

class SignupSourceImpl extends AuthSource {
  final FirebaseAuth auth;
  final FirebaseFirestore store;
  final GoogleSignIn _googleSignIn;
  SignupSourceImpl(this.store, this._googleSignIn, {required this.auth});
  @override
  Future<void> signUp(Signupmodel model) async {
    try {
      final userCredential = await auth.createUserWithEmailAndPassword(
        email: model.email!,
        password: model.password!,
      );

      ///for creating unique id
      final uid = userCredential.user?.uid;
      print("created uid ");

      //////for user colllection
      ///how to add the other datas to db

      final user = await store.collection('users').doc(uid).set({
        "uid": uid,
        "username": model.username,
        "email": model.email,
        "password": model.password,
        "confrimpassword": model.confirmpass,
        "phone": model.phone,
        "createdAt": DateTime.now().toIso8601String(),
      });

      log("✅ User created successfully in Firestore 😎");
    } on FirebaseAuthException catch (e) {
      throw (e.message ?? "Authentication failed");
    } on FirebaseException catch (e) {
      // Firestore write failures
      throw (e.message ?? "Database error");
    } catch (e) {
      throw ("Something went wrong");
    }
  }

  @override
  Future<UserModel> Login(LoginModel loginmodel) async {
    try {
      final usercredential = await auth.signInWithEmailAndPassword(
        email: loginmodel.email,
        password: loginmodel.password,
      );
      ////for taking uid for findiing correct user
      final uid = usercredential.user!.uid;

      // Fetch user data from Firestore
      final doc = await store.collection('users').doc(uid).get();

      if (!doc.exists) {
        throw ("User record not found in database.");
      }
      return UserModel.fromJson(doc.data()!);
    } on FirebaseAuthException catch (e) {
      throw (e.message.toString());
    } on FirebaseException catch (e) {
      throw (e.message.toString());
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<void> Resetpassword(String email) async {
    try {
      await auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw (e.message.toString());
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Future<void> GoogleSignin() async {
    try {
      final GoogleSignInAccount? googleuser = await _googleSignIn.signIn();
      if (googleuser != null) {
        final GoogleSignInAuthentication googleauth =
            await googleuser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleauth.accessToken,
          idToken: googleauth.idToken,
        );

        final UserCredential userCredential = await auth.signInWithCredential(
          credential,
        );
      }
    } catch (e) {
      throw e.toString();
    }
  }
}
