// lib/models/shoe_model.dart

class Shoe {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String imageUrl; // Path ke gambar di assets
  final String description;
  final List<String> sizes;
  final List<int> colors; // direpresentasikan sebagai 0xFFRRGGBB

  Shoe({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.sizes,
    required this.colors,
  });
}

// Data Dummy dengan brand bervariasi untuk filter
final List<Shoe> dummyShoes = [
  Shoe(
    id: '1',
    name: 'Nike Air Jordan X',
    brand: 'Nike',
    price: 185.00,
    imageUrl: 'assets/images/jordan_x.png',
    description: 'Degantly designed to make you look more elegant, plus made from the best materials of its class as well as the technology embedded in these shoes.',
    sizes: ['40', '41', '42', '43'],
    colors: [0xFF000000, 0xFFF44336, 0xFF4CAF50],
  ),
  Shoe(
    id: '2',
    name: 'Sky Moon',
    brand: 'New Balance',
    price: 150.00,
    imageUrl: 'assets/images/sky_moon.png',
    description: 'A comfortable shoe for everyday wear.',
    sizes: ['41', '42'],
    colors: [0xFFFFFFFF, 0xFF9E9E9E],
  ),
  Shoe(
    id: '3',
    name: 'Air Zoom Jr',
    brand: 'Puma',
    price: 125.00,
    imageUrl: 'assets/images/zoom_jr.png',
    description: 'Perfect for sports and running.',
    sizes: ['39', '40', '41', '42'],
    colors: [0xFF2196F3],
  ),
  Shoe(
    id: '4',
    name: 'Running Air',
    brand: 'Adidas',
    price: 170.00,
    imageUrl: 'assets/images/running_air.png',
    description: 'Lightweight and built for speed.',
    sizes: ['42', '43', '44'],
    colors: [0xFFFF9800, 0xFF795548],
  ),
];