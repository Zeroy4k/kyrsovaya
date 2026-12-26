import 'package:flutter/material.dart';
import '../models/dish.dart';

class CartScreen extends StatelessWidget {
  final List<CartItem> items;
  final void Function(String itemId, int delta) onChangeQty;
  final VoidCallback onClear;
  final VoidCallback onSubmitOrder;

  const CartScreen({
    super.key,
    required this.items,
    required this.onChangeQty,
    required this.onClear,
    required this.onSubmitOrder,
  });

  static const Color accent = Color(0xFFE85D2A);

  int get _total => items.fold(0, (sum, item) => sum + item.price * item.qty);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        title: const Text('Корзина', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          if (items.isNotEmpty)
            TextButton(
              onPressed: onClear,
              child: const Text('Очистить', style: TextStyle(color: Color(0xFFD93025))),
            ),
        ],
      ),
      body: items.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Корзина пуста. Добавьте блюда из меню, чтобы оформить заказ.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF6E6E73)),
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE8E3DC)),
                  ),
                  child: Row(
                    children: [
                      if (item.image != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(item.image!, width: 58, height: 58, fit: BoxFit.cover),
                        )
                      else
                        Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFDECE5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            item.shortLetter,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: accent),
                          ),
                        ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                            Text('${item.price} ₽ за шт', style: const TextStyle(fontSize: 13, color: Color(0xFF6E6E73))),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            onPressed: () => onChangeQty(item.id, -1),
                          ),
                          Text('${item.qty}', style: const TextStyle(fontWeight: FontWeight.w700)),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            onPressed: () => onChangeQty(item.id, 1),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFE8E3DC))),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Доставка', style: TextStyle(color: Color(0xFF6E6E73))),
                        Text('Бесплатно', style: TextStyle(color: Color(0xFF1E8E3E), fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Итого', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                        Text('$_total ₽', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: onSubmitOrder,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Оформить заказ', style: TextStyle(fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
