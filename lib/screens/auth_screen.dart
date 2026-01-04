import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Kayıt Olma Fonksiyonu
  Future<User?> kayitOl(String email, String password) async {
    try {
      UserCredential sonuc = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      return sonuc.user;
    } catch (e) {
      print("Kayıt hatası: $e");
      return null;
    }
  }

  // Giriş Yapma Fonksiyonu
  Future<User?> girisYap(String email, String password) async {
    try {
      UserCredential sonuc = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return sonuc.user;
    } catch (e) {
      print("Giriş hatası: $e");
      return null;
    }
  }
}