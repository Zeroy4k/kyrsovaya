import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../models/dish.dart';

class DishDetailSheet extends StatefulWidget {
  final Dish dish;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final ValueChanged<Dish> onAddDish;
  final ValueChanged<AddonItem> onAddAddon;
  final VoidCallback onOpenCart;
  final ValueChanged<Dish> onOpenDish;

  const DishDetailSheet({
    super.key,
    required this.dish,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddDish,
    required this.onAddAddon,
    required this.onOpenCart,
    required this.onOpenDish,
  });

  @override
  State<DishDetailSheet> createState() => _DishDetailSheetState();
}

class _DishDetailSheetState extends State<DishDetailSheet> {
  static const Color accent = Color(0xFFE85D2A);
  int _tabIndex = 0; // 0 = Дополнительно, 1 = Похожие, 2 = Отзывы

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 240,
                  width: double.infinity,
                  child: Image.asset(dish.image, fit: BoxFit.cover),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _CircleBtn(
                          icon: Icons.chevron_left_rounded,
                          onTap: () => Navigator.of(context).pop(),
                        ),
                        _CircleBtn(
                          icon: Icons.shopping_cart_outlined,
                          onTap: widget.onOpenCart,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Transform.translate(
              offset: const Offset(0, -20),
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFFF7F5F2),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            dish.name,
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                          ),
                        ),
                        IconButton.outlined(
                          onPressed: widget.onToggleFavorite,
                          icon: Icon(
                            widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: widget.isFavorite ? accent : const Color(0xFF6E6E73),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, size: 16, color: Color(0xFFF4A623)),
                        const SizedBox(width: 4),
                        Text(
                          '${dish.rating.toStringAsFixed(1)} (${dish.reviewsCount})',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 12),
                        Text(dish.time, style: const TextStyle(color: Color(0xFF6E6E73))),
                        const SizedBox(width: 12),
                        Text(dish.weight, style: const TextStyle(color: Color(0xFF6E6E73))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${dish.price} ₽',
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      dish.description,
                      style: const TextStyle(fontSize: 14, height: 1.5, color: Color(0xFF6E6E73)),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () => widget.onAddDish(dish),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: Text(
                          'Добавить в корзину · ${dish.price} ₽',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        _TabButton(label: 'Дополнительно', selected: _tabIndex == 0, onTap: () => setState(() => _tabIndex = 0)),
                        const SizedBox(width: 18),
                        _TabButton(label: 'Похожие', selected: _tabIndex == 1, onTap: () => setState(() => _tabIndex = 1)),
                        const SizedBox(width: 18),
                        _TabButton(label: 'Отзывы', selected: _tabIndex == 2, onTap: () => setState(() => _tabIndex = 2)),
                      ],
                    ),
                    const Divider(height: 1, color: Color(0xFFE8E3DC)),
                    const SizedBox(height: 14),
                    if (_tabIndex == 0) ..._buildAddons(),
                    if (_tabIndex == 1) ..._buildSimilar(dish),
                    if (_tabIndex == 2) ..._buildReviews(dish),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAddons() {
    return kAddons
        .map(
          (addon) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE8E3DC)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(addon.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(addon.subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF6E6E73))),
                    ],
                  ),
                ),
                Text('${addon.price} ₽', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(width: 10),
                InkWell(
                  onTap: () => widget.onAddAddon(addon),
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDECE5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.add, size: 18, color: accent),
                  ),
                ),
              ],
            ),
          ),
        )
        .toList();
  }

  List<Widget> _buildSimilar(Dish current) {
    final list = kDishes.where((d) => d.id != current.id).toList()
      ..sort((a, b) => (a.category == current.category ? 0 : 1).compareTo(b.category == current.category ? 0 : 1));
    return list
        .take(3)
        .map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE8E3DC)),
            ),
            child: ListTile(
              onTap: () => widget.onOpenDish(item),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(item.image, width: 54, height: 54, fit: BoxFit.cover),
              ),
              title: Text(item.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
              subtitle: Text('${item.weight} · ${item.time}', style: const TextStyle(fontSize: 12)),
              trailing: Text('${item.price} ₽', style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        )
        .toList();
  }

  List<Widget> _buildReviews(Dish dish) {
    return dish.reviews
        .map(
          (r) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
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
                    Text(r.author, style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text(r.date, style: const TextStyle(fontSize: 12, color: Color(0xFF9A9A9F))),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '★' * r.rating + '☆' * (5 - r.rating),
                  style: const TextStyle(color: Color(0xFFF4A623), fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(r.text, style: const TextStyle(fontSize: 13, color: Color(0xFF6E6E73))),
              ],
            ),
          ),
        )
        .toList();
  }
}

class _CircleBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(9), child: Icon(icon, size: 20)),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TabButton({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: selected ? const Color(0xFF1D1D1F) : const Color(0xFF9A9A9F),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2.5,
            width: 56,
            color: selected ? const Color(0xFFE85D2A) : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
