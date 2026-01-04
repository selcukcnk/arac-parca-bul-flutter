import 'dart:async';
import 'package:flutter/material.dart';
import 'services/auth_service.dart'; // Firebase bağlantı servisi
import 'package:firebase_auth/firebase_auth.dart';
import 'ana_sayfa.dart'; 
import 'kayit_ekrani.dart'; 

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // E-posta ve şifreyi okumak için kontrolcüler
  final TextEditingController emailController = TextEditingController();
  final TextEditingController sifreController = TextEditingController();
  
  bool yukleniyor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, 
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SizedBox(height: 100),
                        // --- LOGO BÖLÜMÜ ---
                        Icon(Icons.settings_input_component, size: 100, color: Colors.yellow[700]), 
                        SizedBox(height: 20),
                        Text(
                          "PARÇA BUL",
                          style: TextStyle(color: Colors.yellow[700], fontSize: 32, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 50),
                        
                        // --- GİRİŞ ALANLARI ---
                        TextField(
                          controller: emailController, // Kontrolcüyü bağladık
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "E-posta",
                            labelStyle: TextStyle(color: Colors.yellow[700]),
                            prefixIcon: Icon(Icons.email, color: Colors.yellow[700]),
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextField(
                          controller: sifreController, // Kontrolcüyü bağladık
                          obscureText: true,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Şifre",
                            labelStyle: TextStyle(color: Colors.yellow[700]),
                            prefixIcon: Icon(Icons.lock, color: Colors.yellow[700]),
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white, width: 2)),
                          ),
                        ),
                        SizedBox(height: 30),

                        // --- GİRİŞ BUTONU ---
                        yukleniyor 
                        ? CircularProgressIndicator(color: Colors.yellow[700])
                        : ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow[700],
                              minimumSize: Size(double.infinity, 50),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () async {
                              final email = emailController.text.trim();
                              final sifre = sifreController.text;

                              if (email.isEmpty || sifre.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text("Lütfen e-posta ve şifre girin!")),
                                );
                                return;
                              }

                              setState(() => yukleniyor = true);

                              try {
                                print('Auth: starting sign-in for $email');

                                final kullanici = await AuthService()
                                    .girisYap(email, sifre)
                                    .timeout(const Duration(seconds: 15), onTimeout: () {
                                  throw TimeoutException('Giriş zaman aşımına uğradı. Lütfen ağ bağlantınızı kontrol edin.');
                                });

                                // Immediately guard against widget being disposed to safely use context
                                if (!mounted) return;

                                if (kullanici != null) {
                                
                                  print('Giriş başarılı: ${kullanici.email}');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Giriş başarılı! Yönlendiriliyorsunuz...")),
                                  );

                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(builder: (context) => AnaSayfa()),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Giriş yapılamadı. Lütfen bilgilerinizi kontrol edin.")),
                                  );
                                }
                              } on TimeoutException catch (e) {
                                final msg = e.message ?? 'Giriş zaman aşımı.';
                                print('Login timeout: $msg');
                                _showError('Zaman Aşımı', msg);
                              } on FirebaseAuthException catch (e) {
                                final msg = e.message ?? 'Giriş sırasında hata oluştu.';
                                print('FirebaseAuthException: $msg');
                                _showError('Giriş Hatası', msg);
                              } catch (e, st) {
                                print('Unknown login error: $e\n$st');
                                _showError('Beklenmeyen Hata', '$e');
                              } finally {
                                if (mounted) setState(() => yukleniyor = false);
                              }
                            },
                            child: Text("GİRİŞ YAP", style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                        SizedBox(height: 15),

                        Spacer(),

                        TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => KayitEkrani()));
                          },
                          child: Text("Henüz hesabın yok mu? Kayıt Ol", style: TextStyle(color: Colors.yellow[700])),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Hata mesajını kullanıcıya göstermek için yardımcı metot
  void _showError(String title, String message) {
    // Eğer widget dispose olduysa, dialog gösterilemez
    if (!mounted) {
      print('_showError skipped (not mounted): $title - $message');
      return;
    }

    // Kısa SnackBar ile bir özet göster
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(title), duration: Duration(seconds: 2)),
    );

    // Ayrıntılı bilgi için AlertDialog göster
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(message)),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text('Kapat')),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    sifreController.dispose();
    super.dispose();
  }
}