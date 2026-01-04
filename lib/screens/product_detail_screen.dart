import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Image.network(product.imageUrl, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 8),
          Text(product.brand + ' - ' + product.model, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('${product.price.toStringAsFixed(2)} ₺'),
          const Spacer(),
          ElevatedButton(onPressed: () {}, child: const Text('Sepete Ekle'))
        ]),
      ),
    );
  }
}