// lib/screens/product_list_screen.dart
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        title: const Text('Produk Kesehatan'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.75, // ✅ diubah dari 0.8 → 0.75
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product),
                  ),
                );
              },
              child: _buildProductCard(product),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 70, // ✅ diubah dari 100 → 70
            color: AppColors.accentLight.withOpacity(0.2),
            child: const Icon(Icons.image, color: AppColors.icon, size: 20),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10), // ✅ dikurangi dari 12 → 10
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Text(
                    'Rp${product.price}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

final List<Product> products = [
  Product(
    id: '1',
    name: 'Vitamin C 1000mg',
    description: 'Meningkatkan daya tahan tubuh',
    price: 45000,
  ),
  Product(
    id: '2',
    name: 'Vitamin D3 1000IU',
    description: 'Kesehatan tulang & imun',
    price: 55000,
  ),
  Product(
    id: '3',
    name: 'Zinc Gluconate',
    description: 'Mendukung sistem imun',
    price: 35000,
  ),
  Product(
    id: '4',
    name: 'Omega-3 Fish Oil',
    description: 'Kesehatan jantung & otak',
    price: 85000,
  ),
  Product(
    id: '5',
    name: 'Masker Kesehatan',
    description: '3 lapis, anti debu & polusi',
    price: 25000,
  ),
  Product(
    id: '6',
    name: 'Termometer Digital',
    description: 'Akurasi tinggi, cepat',
    price: 65000,
  ),
];
