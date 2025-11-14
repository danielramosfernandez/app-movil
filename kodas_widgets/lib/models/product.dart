class Product {
  final int? id;
  final String name;
  final String? description;
  final double price;
  final int stock;

  Product({
    this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['nombre'],  // <--- tu backend manda "nombre"
      description: json['descripcion'], // puede ser NULL
      price: (json['precio'] as num).toDouble(), // <--- tu backend manda "precio"
      stock: json['stock'] ?? 0, // si no existe, ponemos 0
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': name,            // <--- importantísimo
      'descripcion': description,
      'precio': price,
      'stock': stock,
    };
  }
}
