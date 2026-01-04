import 'package:flutter/material.dart';
import 'services/auth_service.dart'; // AuthService dosyasını import ediyoruz
import 'ana_sayfa.dart';

class KayitEkrani extends StatefulWidget {
  const KayitEkrani({Key? key}) : super(key: key);

  @override
  _KayitEkraniState createState() => _KayitEkraniState();
}

class _KayitEkraniState extends State<KayitEkrani> {
  // Yazılanları okumak için kontrolcüler
  final TextEditingController emailController = TextEditingController();
  final TextEditingController sifreController = TextEditingController();
  
  // İşlem sırasında butonu pasif yapmak için bir değişken
  bool yukleniyor = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Parça Bul'a Kayıt Ol"),
        backgroundColor: Colors.yellow[700], // Uygulama temasına uygun hale getirdik
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SizedBox(height: 20),
                        // E-POSTA ALANI
                        TextField(
                          controller: emailController, // Buraya bağladık
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "E-posta",
                            labelStyle: TextStyle(color: Colors.yellow[700]),
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                          ),
                        ),
                        SizedBox(height: 15),
                        // ŞİFRE ALANI
                        TextField(
                          controller: sifreController, // Buraya bağladık
                          obscureText: true,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Şifre",
                            labelStyle: TextStyle(color: Colors.yellow[700]),
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                          ),
                        ),
                        SizedBox(height: 30),

                        // KAYIT OL BUTONU
                        yukleniyor
                            ? Center(child: CircularProgressIndicator(color: Colors.yellow[700]))
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.yellow[700],
                                  minimumSize: Size(double.infinity, 50),
                                ),
                                onPressed: () async {
                                  final email = emailController.text.trim();
                                  final sifre = sifreController.text.trim();

                                  if (email.isEmpty || sifre.isEmpty) {
                                    if (mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Lütfen e-posta ve şifre girin.")),
                                      );
                                    }
                                    return;
                                  }

                                  setState(() => yukleniyor = true);

                                  try {
                                    // AuthService'deki signUp metodunu kullanıyoruz
                                    final sonuc = await AuthService().signUp(email, sifre);

                                    if (mounted) {
                                      if (sonuc != null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Kayıt Başarılı!")),
                                        );
                                        // Kayıt başarılıysa direkt Ana Sayfaya uçuyoruz
                                        Navigator.pushAndRemoveUntil(
                                          context,
                                          MaterialPageRoute(builder: (context) => AnaSayfa()),
                                          (route) => false, // Geri dönmeyi engeller, tertemiz bir açılış yapar
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text("Kayıt yapılamadı.")),
                                        );
                                      }
                                    }
                                  } on Exception catch (e) {
                                    // Hataları kullanıcıya göster (context'e güvenmeden önce mounted kontrolü)
                                    if (mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text("Hata: ${e.toString()}")),
                                      );
                                    }
                                  } finally {
                                    if (mounted) setState(() => yukleniyor = false);
                                  }
                                },
                                child: Text("KAYIT OL", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                              ),

                        Spacer(),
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

  @override
  void dispose() {
    emailController.dispose();
    sifreController.dispose();
    super.dispose();
  }
}
