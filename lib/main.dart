// lib/main.dart 

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import file-file lokal
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'models/product.dart';

void main() {
  const Product(id: 1, name: 'Init', price: 0.0);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'App Terintegrasi',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.indigo),

        // --- SOLUSI: HANYA GUNAKAN 'HOME' DENGAN WIDGET BERSYARAT ---
        // Hapus properti 'routes' dan 'builder' jika tidak digunakan secara luas.
        home: Consumer<AuthProvider>(
          builder: (ctx, auth, _) {
            if (auth.isLoggedIn) {
              // Jika sudah login, tampilkan Home
              // Gunakan widget yang memiliki Navigator di dalamnya (MaterialApp)
              return const HomeScreen();
            } else {
              // Jika belum login, tampilkan Login Screen
              return LoginScreen();
            }
          },
        ),
        // -----------------------------------------------------------------
      ),
    );
  }
}
