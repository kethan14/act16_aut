import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<UserCredential> register({
    required String email,
    required String password,
  }) {
    return _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() => _auth.signOut();

  Future<void> sendPasswordReset({String? email}) async {
    final target = email ?? _auth.currentUser?.email;
    if (target == null || target.isEmpty) {
      throw FirebaseAuthException(
        code: 'invalid-email',
        message: 'No email for reset',
      );
    }
    await _auth.sendPasswordResetEmail(email: target);
  }

  User? currentUser() => _auth.currentUser;
}
