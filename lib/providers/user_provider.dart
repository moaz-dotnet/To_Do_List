import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? get firebaseUser => _auth.currentUser;
  String? _username;
  String? get username => _username;

  bool get isLoggedIn => firebaseUser != null;

  UserProvider() {
    _auth.authStateChanges().listen((user) async {
      if (user != null) {
        final doc = await _firestore.collection('users').doc(user.uid).get();
        _username = doc.data()?['username'] as String?;
      } else {
        _username = null;
      }
      notifyListeners();
    });
  }

  Future<String?> register({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await _firestore.collection('users').doc(cred.user!.uid).set({
        'username': username,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
      _username = username;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Unexpected error';
    }
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final doc = await _firestore.collection('users').doc(cred.user!.uid).get();
      _username = doc.data()?['username'] as String?;
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Unexpected error';
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    _username = null;
    notifyListeners();
  }
}
