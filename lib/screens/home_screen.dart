// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import 'cart_detail_screen.dart'; // Import halaman detail cart

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Daftar barang simulasi
  final List<Product> availableProducts = const [
    Product(id: 1, name: 'Kopi Instan', price: 15.0),
    Product(id: 2, name: 'Susu UHT', price: 25.0),
    Product(id: 3, name: 'Roti Gandum', price: 30.0),
    Product(id: 4, name: 'Telur Ayam', price: 50.0),
  ];

  // Fungsi untuk menangani Logout
  void _handleLogout(BuildContext context) {
    // Panggil method logout di AuthProvider
    Provider.of<AuthProvider>(context, listen: false).logout();

    // Opsional: bersihkan keranjang saat logout
    Provider.of<CartProvider>(context, listen: false).clearCart();
  }

  @override
  Widget build(BuildContext context) {
    // Mendapatkan AuthProvider untuk menampilkan nama user
    final auth = Provider.of<AuthProvider>(context);

    // Mendapatkan CartProvider untuk memanggil aksi addItem
    final cartProvider = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Selamat Datang, ${auth.username ?? 'User'}',
        ), // Tampilkan nama user
        backgroundColor: Colors.indigo,
        actions: [
          // 1. Tombol View Cart dan Jumlah Item (Consumer)
          // Menggunakan Consumer agar jumlah item (itemCount) di AppBar
          // otomatis terupdate saat barang ditambahkan.
          Consumer<CartProvider>(
            builder: (context, cart, child) {
              return TextButton.icon(
                onPressed: () {
                  // NAVIGASI ke halaman detail keranjang
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const CartDetailScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                label: Text(
                  '${cart.itemCount}', // Menampilkan jumlah cart
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            },
          ),

          // 2. Tombol Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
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
                // Panggil method addItem di CartProvider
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
