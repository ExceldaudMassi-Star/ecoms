// lib/widgets/sidebar_menu.dart
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../screens/product_list_screen.dart'; // 👈 import halaman produk

class SidebarMenu extends StatelessWidget {
  const SidebarMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      width: 250,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'HealthAI',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
            ),
            const Divider(height: 1, color: AppColors.divider),
            const SizedBox(height: 16),
            _buildMenuItem(context, Icons.monitor_heart, 'Konsultasi AI'),
            _buildMenuItem(
              context,
              Icons.category,
              'Produk Kesehatan',
              onPressed: () {
                if (Scaffold.of(context).hasDrawer) {
                  Navigator.of(context).pop(); // Tutup drawer
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProductListScreen()),
                );
              },
            ),
            _buildMenuItem(context, Icons.shopping_cart_outlined, 'Keranjang'),
            _buildMenuItem(context, Icons.favorite_border, 'Favorit'),
            _buildMenuItem(context, Icons.history, 'Riwayat'),
            const Spacer(),
            _buildMenuItem(context, Icons.person_outline, 'Akun Saya'),
            _buildMenuItem(context, Icons.settings_outlined, 'Pengaturan'),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title, {
    VoidCallback? onPressed,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.icon),
      title: Text(
        title,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: () {
        if (onPressed != null) {
          onPressed();
        } else {
          if (Scaffold.of(context).hasDrawer) {
            Navigator.of(context).pop();
          }
        }
      },
    );
  }
}