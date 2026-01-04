import 'package:flutter/material.dart';

class AnaSayfa extends StatefulWidget {
  @override
  _AnaSayfaState createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  String? secilenMarka;
  String? secilenModel;

  // Bunları sen bana verince değiştireceğiz
  List<String> markalar = ["BMW", "Mercedes", "Fiat", "Renault"];
  Map<String, List<String>> modeller = {
    "BMW": ["320i", "520d"],
    "Mercedes": ["C200", "E250"],
    "Fiat": ["Egea", "Doblo"],
    "Renault": ["Clio", "Megane"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Parça Bul - Filtrele")),
      body: Column(
        children: [
          // MARKA SEÇİMİ
          ListTile(
            title: Text("Marka Seç", style: TextStyle(color: Colors.white)),
            trailing: DropdownButton<String>(
              value: secilenMarka,
              dropdownColor: Colors.grey[900],
              items: markalar.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
              onChanged: (yeni) => setState(() { secilenMarka = yeni; secilenModel = null; }),
            ),
          ),
          // MODEL SEÇİMİ
          if (secilenMarka != null)
            ListTile(
              title: Text("Model Seç", style: TextStyle(color: Colors.white)),
              trailing: DropdownButton<String>(
                value: secilenModel,
                dropdownColor: Colors.grey[900],
                items: modeller[secilenMarka]!.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
                onChanged: (yeni) => setState(() => secilenModel = yeni),
              ),
            ),
        ],
      ),
    );
  }
}