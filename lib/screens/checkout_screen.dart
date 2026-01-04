import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _paymentMethod = 'cod';
  final _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sipariş Bilgileri')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextField(controller: _addressController, decoration: const InputDecoration(labelText: 'Adres')),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('Kapıda Ödeme'),
            leading: Radio(value: 'cod', groupValue: _paymentMethod, onChanged: (v) => setState(() => _paymentMethod = v as String)),
          ),
          ListTile(
            title: const Text('Kredi Kartı (Kart ile ödeme için ek yapılandırma gerekir)'),
            leading: Radio(value: 'card', groupValue: _paymentMethod, onChanged: (v) => setState(() => _paymentMethod = v as String)),
          ),
          const Spacer(),
          ElevatedButton(onPressed: () async {
            // TODO: perform payment (if card) and place order to Firestore
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Sipariş gönderildi (stub)')));
            Navigator.of(context).popUntil((route) => route.isFirst);
          }, child: const Text('Siparişi Tamamla'))
        ]),
      ),
    );
  }
}