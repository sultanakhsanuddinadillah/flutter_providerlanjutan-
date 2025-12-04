// lib/screens/cart_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartDetailScreen extends StatelessWidget {
  const CartDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pesanan'),
        backgroundColor: Colors.teal,
      ),
      // Consumer ini akan me-rebuild hanya bagian body ketika keranjang berubah
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          // KONDISI 1: Jika keranjang kosong
          if (cart.items.isEmpty) {
            return const Center(
              child: Text(
                'Keranjang Anda kosong.',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          // KONDISI 2: Jika keranjang ada isinya
          return Column(
            children: [
              // Bagian daftar item
              Expanded(
                child: ListView(
                  children: cart.items.entries.map((entry) {
                    final product = entry.key;
                    final quantity = entry.value;
                    return ListTile(
                      title: Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Rp ${product.price.toStringAsFixed(2)} x $quantity',
                      ),
                      trailing: Text(
                        'Rp ${(product.price * quantity).toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const Divider(),
              // Bagian Total dan Checkout
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      'TOTAL BELANJA: Rp ${cart.totalAmount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: () {
                        // SIMULASI CHECKOUT: Kosongkan keranjang dan beri notifikasi
                        cart.clearCart();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Pesanan berhasil diproses! Keranjang dikosongkan.',
                            ),
                          ),
                        );
                        // Kembali ke halaman sebelumnya
                        Navigator.of(context).pop();
                      },
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(double.infinity, 50),
                        backgroundColor: Colors.teal,
                      ),
                      child: const Text(
                        'Checkout dan Bayar',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
