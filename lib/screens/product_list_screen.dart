import 'package:flutter/material.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: wire to Firestore products stream and add filters (model, marka, parça)
    return Scaffold(
      appBar: AppBar(title: const Text('Ürünler')),
      body: const Center(child: Text('Ürün listesi burada gösterilecek (filter eklenmeli)')),
    );
  }
}