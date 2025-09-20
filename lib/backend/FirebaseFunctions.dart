
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';

final _firebaseAuth = FirebaseAuth.instance;
final _googleSignIn = GoogleSignIn.instance;

class GoogleAuthService {
  bool _isGoogleSignInInitialized = false;

  GoogleAuthService() {
    _initializeGoogleSignIn();
  }

  Future<void> _initializeGoogleSignIn() async {
    try {
      await _googleSignIn.initialize();
      _isGoogleSignInInitialized = true;
    } catch (e) {
      print('Failed to initialize Google Sign-In: $e');
    }
  }

  Future<void> _ensureGoogleSignInInitialized() async {
    if (!_isGoogleSignInInitialized) {
      await _initializeGoogleSignIn();
    }
  }

  Future<dynamic> signInWithGoogleFirebase() async {
    try {
      await _ensureGoogleSignInInitialized();

      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate(
        scopeHint: ['email'],
      );

      final authClient = _googleSignIn.authorizationClient;
      final authorization = await authClient.authorizationForScopes(['email']);

      final credential = GoogleAuthProvider.credential(
        accessToken: authorization?.accessToken,
        idToken: googleUser.authentication.idToken
      );

      final userCredential = await _firebaseAuth.signInWithCredential(credential);
      print(userCredential.user!.uid);

      return userCredential;
    } on PlatformException catch (err) {
    if (err.code == 'sign_in_canceled') {
      return "Sign in cancelled";
    } else {
      return "Error signing in";
    }
  } catch (e) {
    return "Error signing in";
  }
    }

}

class EmailAuthService {
  Future<dynamic> registerUserEmailPassword(String email, String password) async {
    try {
      final cred = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      return cred; 
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        return 'The account already exists for that email.';
      }

    } catch (e) {
      print(e.toString());
    }
  }
}

Future<void> signOutUser() async {
    await _firebaseAuth.signOut();
    await _googleSignIn.signOut();
  }


