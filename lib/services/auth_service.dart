import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<User?> signIn(String email, String password) async {
    print('AuthService.signIn start: $email');
    try {
      final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      print('AuthService.signIn success: ${cred.user?.email}');
      return cred.user;
    } catch (e, st) {
      print('AuthService.signIn error: $e\n$st');
      rethrow;
    }
  }

  Future<User?> signUp(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return cred.user;
  }

  // Türkçe isimli yardımcı metod: girisYap
  Future<User?> girisYap(String email, String password) => signIn(email, password);

  Future<void> signOut() async {
    await _auth.signOut();
  }
}