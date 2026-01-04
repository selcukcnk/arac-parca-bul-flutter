import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: show cart state using Riverpod
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: const Center(child: Text('Sepetiniz boş (örnek)')),
      floatingActionButton: FloatingActionButton.extended(onPressed: () {
        Navigator.of(context).pushNamed('/checkout');
      }, label: const Text('Sipariş Ver')),
    );
  }
}