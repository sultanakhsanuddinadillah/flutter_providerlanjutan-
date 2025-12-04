// lib/models/product.dart (SETELAH PERBAIKAN FINAL)

class Product {
  final int id;
  final String name;
  final double price;

  const Product({required this.id, required this.name, required this.price});



  // 1. Override operator == (Equality)
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    // Dua objek Product dianggap sama jika ID mereka sama
    return other is Product && other.id == id;
  }

  // 2. Override hashCode
  
  @override
  int get hashCode => id.hashCode;
}
