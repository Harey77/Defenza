import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  User? _user;
  UserModel? _userModel;
  bool _isLoading = false;

  User? get user => _user;
  UserModel? get userModel => _userModel;
  bool get isLoading => _isLoading;

  Future<void> signInWithPhone(String phoneNumber) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Firebase phone auth
      await _firebaseService.signInWithPhone(phoneNumber);
      _user = FirebaseAuth.instance.currentUser;
      await loadUserProfile();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserProfile() async {
    if (_user != null) {
      // Load from Firestore
      _userModel = await _firebaseService.loadUser(_user!.uid);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    _user = null;
    _userModel = null;
    notifyListeners();
  }
}

