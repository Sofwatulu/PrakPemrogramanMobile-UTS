// lib/views/detail_page.dart

import 'package:flutter/material.dart';
import 'package:perfect_shoes_uts/models/shoe_model.dart';
import 'package:perfect_shoes_uts/views/cart_page.dart';
import 'package:perfect_shoes_uts/main.dart';

class DetailPage extends StatefulWidget {
  static const String routeName = '/detail';
  final Shoe shoe;
  const DetailPage({super.key, required this.shoe});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  String? _selectedSize;

  @override
  Widget build(BuildContext context) {
    final Shoe shoe = widget.shoe;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Detail',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
            onPressed: () {
              // Navigasi ke keranjang dari detail
              Navigator.pushNamed(context, CartPage.routeName);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(shoe.brand, style: const TextStyle(color: Colors.grey)),
                  Text(
                    shoe.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(' 4.9 (130 Reviews)'), // Placeholder
                    ],
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: Image.asset(shoe.imageUrl, height: 250),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    shoe.description,
                    style: const TextStyle(color: Colors.grey, height: 1.5),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Size',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 50,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: shoe.sizes.length,
                      itemBuilder: (context, index) {
                        return _buildSizeChip(shoe.sizes[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          _buildAddToCartBar(context),
        ],
      ),
    );
  }

  Widget _buildSizeChip(String size) {
    final bool isActive = _selectedSize == size;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(size),
        selected: isActive,
        onSelected: (isSelected) {
          setState(() {
            _selectedSize = isSelected ? size : null;
          });
        },
        selectedColor: Colors.black,
        labelStyle: TextStyle(color: isActive ? Colors.white : Colors.black),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
          side: const BorderSide(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildAddToCartBar(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 10,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Price', style: TextStyle(color: Colors.grey)),
                Text(
                  '\$${widget.shoe.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                if (_selectedSize != null) {
                  cart.addItem(widget.shoe, _selectedSize!);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.black,
                      content: Text(
                        '${widget.shoe.name} (Size: $_selectedSize) added to cart',
                        style: const TextStyle(color: Colors.white),
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  // Navigasi ke keranjang setelah berhasil menambah
                  Navigator.pushNamed(context, CartPage.routeName);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Colors.red,
                      content: Text(
                        'Please select a size first!',
                        style: TextStyle(color: Colors.white),
                      ),
                      duration: Duration(seconds: 2),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: const Text(
                'Add to cart',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}