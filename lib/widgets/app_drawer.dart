import 'package:flutter/material.dart';
import '../data/menu_data.dart';

class AppDrawer extends StatelessWidget {
  final int ordersCount;
  final int cartCount;
  final int favoritesCount;
  final VoidCallback onSelectMenu;
  final VoidCallback onSelectOrders;
  final VoidCallback onSelectCart;
  final VoidCallback onSelectFavorites;

  const AppDrawer({
    super.key,
    required this.ordersCount,
    required this.cartCount,
    required this.favoritesCount,
    required this.onSelectMenu,
    required this.onSelectOrders,
    required this.onSelectCart,
    required this.onSelectFavorites,
  });

  static const Color accent = Color(0xFFE85D2A);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFFF7F5F2),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    backgroundColor: accent,
                    child: Text(
                      kUserInitials,
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(kUserName, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                        Text(kUserEmail, style: TextStyle(fontSize: 12, color: Color(0xFF6E6E73))),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout_rounded),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const Divider(height: 32, color: Color(0xFFE8E3DC)),
              _DrawerTile(label: 'Всё меню', active: true, onTap: onSelectMenu),
              _DrawerTile(label: 'Мои заказы', count: ordersCount, onTap: onSelectOrders),
              _DrawerTile(label: 'Корзина', count: cartCount, isAccent: true, onTap: onSelectCart),
              _DrawerTile(label: 'Избранное', count: favoritesCount, onTap: onSelectFavorites),
              const Spacer(),
              const Divider(color: Color(0xFFE8E3DC)),
              const Text(
                'Доставка ежедневно с 10:00 до 23:00',
                style: TextStyle(fontSize: 12, color: Color(0xFF6E6E73)),
              ),
              const SizedBox(height: 4),
              const Text(
                '+7 (351) 240-18-09',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerTile extends StatelessWidget {
  final String label;
  final int? count;
  final bool active;
  final bool isAccent;
  final VoidCallback onTap;

  const _DrawerTile({
    required this.label,
    required this.onTap,
    this.count,
    this.active = false,
    this.isAccent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: active ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        onTap: onTap,
        title: Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: active ? const Color(0xFFE85D2A) : const Color(0xFF1D1D1F),
          ),
        ),
        trailing: count == null
            ? null
            : Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: isAccent ? const Color(0xFFE85D2A) : const Color(0xFFF0ECE6),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isAccent ? Colors.white : const Color(0xFF6E6E73),
                  ),
                ),
              ),
      ),
    );
  }
}
