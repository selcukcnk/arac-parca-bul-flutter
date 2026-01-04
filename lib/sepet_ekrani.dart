import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // Firestore için gerekli
import 'package:firebase_auth/firebase_auth.dart'; // Kullanıcı ID'sini almak için

class SepetEkrani extends StatefulWidget {
  const SepetEkrani({Key? key}) : super(key: key);

  @override
  State<SepetEkrani> createState() => _SepetEkraniState();
}

class _SepetEkraniState extends State<SepetEkrani> {
  int _secilenOdeme = 1; // 1: Kart, 2: Kapıda Ödeme
  
  // Verileri okumak için kontrolcüler
  final TextEditingController adresController = TextEditingController();
  final TextEditingController telefonController = TextEditingController();
  final TextEditingController kartNoController = TextEditingController();

  // Firestore'a sipariş gönderme fonksiyonu
  Future<void> siparisiTamamla() async {
    try {
      String userId = FirebaseAuth.instance.currentUser?.uid ?? "misafir";
      
      // Firebase'de "orders" koleksiyonuna veri ekliyoruz
      await FirebaseFirestore.instance.collection('orders').add({
        'user_id': userId,
        'adres': adresController.text,
        'telefon': telefonController.text,
        'odeme_yontemi': _secilenOdeme == 1 ? "Kredi Kartı" : "Kapıda Ödeme",
        'kart_numarasi': _secilenOdeme == 1 ? kartNoController.text : "N/A",
        'urun_adi': "Fren Balatası", // Örnek ürün
        'fiyat': "450 TL",
        'tarih': FieldValue.serverTimestamp(), // Sipariş zamanı
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Siparişiniz Başarıyla Alındı!", style: TextStyle(color: Colors.black)), backgroundColor: Colors.yellow[700]),
      );
      
      // Başarılıysa alanları temizle
      adresController.clear();
      telefonController.clear();
      kartNoController.clear();
      
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Hata: Sipariş gönderilemedi: $e")),
        );
      } else {
        // Eğer widget dispose olduysa sessizce logla (production'da print kaldırılmalı)
        // print('Sipariş gönderilemedi (widget disposed): $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, //
      appBar: AppBar(
        title: Text("Sepetim ve Ödeme", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.yellow[700], //
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Text("Sipariş Verilecek Ürünler", style: TextStyle(color: Colors.yellow[700], fontSize: 18, fontWeight: FontWeight.bold)),
                        Divider(color: Colors.yellow[700]),
                        ListTile(
                          title: Text("Örnek Parça: Fren Balatası", style: TextStyle(color: Colors.white)), 
                          subtitle: Text("450 TL", style: TextStyle(color: Colors.yellow[700])),
                          leading: Icon(Icons.shopping_cart, color: Colors.yellow[700]),
                        ),
                        
                        const SizedBox(height: 30),
                        Text("Teslimat Bilgileri", style: TextStyle(color: Colors.yellow[700], fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        TextField(
                          controller: adresController,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Adres", 
                            labelStyle: TextStyle(color: Colors.white70),
                            filled: true, 
                            fillColor: Colors.white10,
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                          ),
                        ),
                        SizedBox(height: 10),
                        TextField(
                          controller: telefonController,
                          keyboardType: TextInputType.phone,
                          style: TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            labelText: "Telefon", 
                            labelStyle: TextStyle(color: Colors.white70),
                            filled: true, 
                            fillColor: Colors.white10,
                            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
                          ),
                        ),
                        
                        SizedBox(height: 30),
                        Text("Ödeme Yöntemi", style: TextStyle(color: Colors.yellow[700], fontSize: 18, fontWeight: FontWeight.bold)),
                        Column(
                          children: [
                            RadioListTile<int>(
                              title: const Text("Kredi Kartı"),
                              activeColor: Colors.yellow[700],
                              value: 1,
                              groupValue: _secilenOdeme,
                              onChanged: (val) => setState(() => _secilenOdeme = val ?? 1),
                            ),
                            RadioListTile<int>(
                              title: const Text("Kapıda Ödeme"),
                              activeColor: Colors.yellow[700],
                              value: 2,
                              groupValue: _secilenOdeme,
                              onChanged: (val) => setState(() => _secilenOdeme = val ?? 2),
                            ),
                          ],
                        ),
                        
                        if (_secilenOdeme == 1)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: KartNumarasiField(controller: kartNoController),
                          ),

                        const Spacer(),

                        const SizedBox(height: 40),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow[700], 
                            minimumSize: Size(double.infinity, 55),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () {
                            if (adresController.text.isNotEmpty && telefonController.text.isNotEmpty) {
                              siparisiTamamla(); // Firebase'e gönder
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Lütfen adres ve telefon giriniz!")));
                            }
                          },
                          child: Text("SİPARİŞİ TAMAMLA", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18)),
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
}

// Kart numarası alanını ayrı, test edilebilir bir widget olarak tutuyoruz
class KartNumarasiField extends StatelessWidget {
  final TextEditingController controller;

  const KartNumarasiField({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Kart Numarası",
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.yellow[700]!)),
      ),
    );
  }
}