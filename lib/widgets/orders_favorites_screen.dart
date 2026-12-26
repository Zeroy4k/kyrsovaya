import 'package:flutter/material.dart';
import '../models/dish.dart';

class OrdersScreen extends StatelessWidget {
  final List<OrderRecord> orders;

  const OrdersScreen({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        title: const Text('Мои заказы', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: orders.isEmpty
          ? const Center(child: Text('Заказов пока нет'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8E3DC)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Заказ ${order.id}', style: const TextStyle(fontWeight: FontWeight.w700)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE6F4EA),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              order.status,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E8E3E)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('${order.date} · г. ${order.city}', style: const TextStyle(fontSize: 12, color: Color(0xFF9A9A9F))),
                      const SizedBox(height: 8),
                      Text(
                        order.items.map((e) => '${e.name} × ${e.qty}').join(', '),
                        style: const TextStyle(fontSize: 13, color: Color(0xFF6E6E73)),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text('${order.total} ₽', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  final List<Dish> dishes;
  final ValueChanged<Dish> onOpenDish;

  const FavoritesScreen({
    super.key,
    required this.dishes,
    required this.onOpenDish,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        title: const Text('Избранное', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: dishes.isEmpty
          ? const Center(child: Text('В избранном пока пусто'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: dishes.length,
              itemBuilder: (context, index) {
                final dish = dishes[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8E3DC)),
                  ),
                  child: ListTile(
                    onTap: () => onOpenDish(dish),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(dish.image, width: 54, height: 54, fit: BoxFit.cover),
                    ),
                    title: Text(dish.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${dish.weight} · ${dish.time}'),
                    trailing: Text('${dish.price} ₽', style: const TextStyle(fontWeight: FontWeight.w800)),
                  ),
                );
              },
            ),
    );
  }
}
