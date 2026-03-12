import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../models/emergency_contact.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<User?> signInWithPhone(String phone) async {
    // Implement phone auth flow
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        // Handle error
      },
      codeSent: (String verificationId, int? resendToken) {
        // Store verificationId for OTP
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
    return _auth.currentUser;
  }

  Future<void> saveUser(UserModel user) async {
    await _db.collection('users').doc(user.id).set(user.toJson());
  }

  Stream<List<EmergencyContact>> getContacts(String userId) {
    return _db.collection('users').doc(userId).collection('contacts').snapshots().map(
      (snapshot) => snapshot.docs.map((doc) => EmergencyContact.fromJson(doc.data())).toList()
    );
  }

  Future<void> saveContact(String userId, EmergencyContact contact) async {
    await _db.collection('users').doc(userId).collection('contacts').doc(contact.id).set(contact.toJson());
  }
}

