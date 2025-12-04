// lib/screens/product_list_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart'; // <--- Perbaikan jalur impor

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  // Daftar barang simulasi (sekarang valid karena Product::const)
final List<Product> availableProducts = const [
    Product(id: 1, name: 'Kopi Instan', price: 15.0),
    Product(id: 2, name: 'Susu UHT', price: 25.0),
    Product(id: 3, name: 'Roti Gandum', price: 30.0),
    Product(id: 4, name: 'Telur Ayam', price: 50.0),
  ];
  @override
  Widget build(BuildContext context) {
    // Mengakses CartProvider tanpa listen: true (hanya untuk memanggil method/aksi)
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Barang'),
        backgroundColor: Colors.indigo,
        actions: [
          // Widget yang MENDENGARKAN perubahan state cart
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Center(
                  // Menampilkan jumlah cart yang akan otomatis update
                  child: Text(
                    '🛒 Cart: ${cart.itemCount}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: availableProducts.length,
        itemBuilder: (context, index) {
          final product = availableProducts[index];
          return ListTile(
            title: Text(
              product.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Rp ${product.price.toStringAsFixed(2)}'),
            trailing: ElevatedButton.icon(
              icon: const Icon(Icons.add_shopping_cart, size: 18),
              label: const Text('Tambah ke Cart'),
              onPressed: () {
                // Memanggil method addItem di Provider
                cartProvider.addItem(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${product.name} ditambahkan!')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
