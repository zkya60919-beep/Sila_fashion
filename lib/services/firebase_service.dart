import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../shared/models/user_model.dart';

class AppFirebaseService {
  static final AppFirebaseService _instance = AppFirebaseService._();
  static AppFirebaseService get instance => _instance;
  AppFirebaseService._();

  static const adminEmail = 'ahmedzakimo7@gmail.com';

  final auth.FirebaseAuth _auth = auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  bool get isAdmin => _currentUser?.email == adminEmail;

  Future<UserModel> signIn(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(email: email, password: password);
    final uid = result.user!.uid;
    final doc = await _firestore.collection('users').doc(uid).get();
    if (doc.exists) {
      _currentUser = UserModel.fromJson(doc.data()!);
      if (email == adminEmail && !_currentUser!.isAdmin) {
        _currentUser = _currentUser!.copyWith(isAdmin: true);
        await _firestore.collection('users').doc(uid).update({'isAdmin': true});
      }
    } else {
      _currentUser = UserModel(
        uid: uid,
        fullName: email.split('@').first,
        email: email,
        isAdmin: email == adminEmail,
        createdAt: DateTime.now(),
        referralCode: uid.substring(0, 8).toUpperCase(),
      );
      await _firestore.collection('users').doc(uid).set(_currentUser!.toJson());
    }
    return _currentUser!;
  }

  Future<UserModel> signUp(String email, String password, String fullName) async {
    final result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    final uid = result.user!.uid;
    _currentUser = UserModel(
      uid: uid,
      fullName: fullName,
      email: email,
      isAdmin: email == adminEmail,
      createdAt: DateTime.now(),
      referralCode: uid.substring(0, 8).toUpperCase(),
    );
    await _firestore.collection('users').doc(uid).set(_currentUser!.toJson());
    return _currentUser!;
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _currentUser = null;
  }

  Future<void> updateUser({String? fullName, String? phoneNumber, String? address}) async {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(
      fullName: fullName ?? _currentUser!.fullName,
      phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
      address: address ?? _currentUser!.address,
    );
    await _firestore.collection('users').doc(_currentUser!.uid).update(_currentUser!.toJson());
  }

  Future<UserModel?> restoreSession() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (doc.exists) {
      _currentUser = UserModel.fromJson(doc.data()!);
      if (user.email == adminEmail && !_currentUser!.isAdmin) {
        _currentUser = _currentUser!.copyWith(isAdmin: true);
        await _firestore.collection('users').doc(user.uid).update({'isAdmin': true});
      }
    } else {
      _currentUser = UserModel(
        uid: user.uid,
        fullName: user.email?.split('@').first ?? 'User',
        email: user.email ?? '',
        isAdmin: user.email == adminEmail,
        createdAt: DateTime.now(),
        referralCode: user.uid.substring(0, 8).toUpperCase(),
      );
      await _firestore.collection('users').doc(user.uid).set(_currentUser!.toJson());
    }
    return _currentUser;
  }
}
