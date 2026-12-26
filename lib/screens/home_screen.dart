import 'package:flutter/material.dart';
import '../data/menu_data.dart';
import '../models/dish.dart';
import '../widgets/app_drawer.dart';
import '../widgets/cart_sheet.dart';
import '../widgets/dish_card.dart';
import '../widgets/dish_detail_sheet.dart';
import '../widgets/orders_favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const Color accent = Color(0xFFE85D2A);

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchController = TextEditingController();

  String _selectedCity = kCities.first;
  String _selectedCategory = 'all';
  String _searchQuery = '';

  final Set<String> _favoriteIds = {};
  final List<CartItem> _cart = [];
  final List<OrderRecord> _orders = List<OrderRecord>.from(kInitialOrders);

  int get _cartCount => _cart.fold(0, (sum, item) => sum + item.qty);

  List<Dish> get _filteredDishes {
    final q = _searchQuery.trim().toLowerCase();
    return kDishes.where((dish) {
      final matchCat = _selectedCategory == 'all' || dish.category == _selectedCategory;
      final matchQuery = q.isEmpty ||
          dish.name.toLowerCase().contains(q) ||
          dish.description.toLowerCase().contains(q);
      return matchCat && matchQuery;
    }).toList();
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 2)));
  }

  void _toggleFavorite(String dishId) {
    setState(() {
      if (_favoriteIds.contains(dishId)) {
        _favoriteIds.remove(dishId);
        _showSnack('Удалено из избранного');
      } else {
        _favoriteIds.add(dishId);
        _showSnack('Добавлено в избранное');
      }
    });
  }

  void _addDishToCart(Dish dish) {
    setState(() {
      final existing = _cart.where((e) => e.id == dish.id).firstOrNull;
      if (existing != null) {
        existing.qty += 1;
      } else {
        _cart.add(CartItem(
          id: dish.id,
          name: dish.name,
          price: dish.price,
          image: dish.image,
          shortLetter: dish.name.characters.first,
        ));
      }
    });
    _showSnack('Добавлено: ${dish.name}');
  }

  void _addAddonToCart(AddonItem addon) {
    setState(() {
      final existing = _cart.where((e) => e.id == addon.id).firstOrNull;
      if (existing != null) {
        existing.qty += 1;
      } else {
        _cart.add(CartItem(
          id: addon.id,
          name: addon.name,
          price: addon.price,
          shortLetter: addon.shortLetter,
          isAddon: true,
        ));
      }
    });
    _showSnack('Добавлено: ${addon.name}');
  }

  void _changeCartQty(String itemId, int delta) {
    setState(() {
      final idx = _cart.indexWhere((e) => e.id == itemId);
      if (idx == -1) return;
      _cart[idx].qty += delta;
      if (_cart[idx].qty <= 0) {
        _cart.removeAt(idx);
      }
    });
  }

  void _clearCart() {
    setState(() => _cart.clear());
    _showSnack('Корзина очищена');
  }

  void _submitOrder() {
    if (_cart.isEmpty) return;
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}.${now.month.toString().padLeft(2, '0')}.${now.year}, '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    final total = _cart.fold(0, (sum, i) => sum + i.price * i.qty);
    final id = 'TB-${1043 + _orders.length}';

    setState(() {
      _orders.insert(
        0,
        OrderRecord(
          id: id,
          date: dateStr,
          status: 'Готовится',
          city: _selectedCity,
          items: _cart.map((i) => OrderLine(name: i.name, qty: i.qty, price: i.price)).toList(),
          total: total,
        ),
      );
      _cart.clear();
    });
    Navigator.of(context).pop();
    _openOrders();
    _showSnack('Заказ $id оформлен!');
  }

  void _openDishDetail(Dish dish) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DishDetailSheet(
          dish: dish,
          isFavorite: _favoriteIds.contains(dish.id),
          onToggleFavorite: () => _toggleFavorite(dish.id),
          onAddDish: _addDishToCart,
          onAddAddon: _addAddonToCart,
          onOpenCart: _openCart,
          onOpenDish: (next) {
            Navigator.of(context).pop();
            _openDishDetail(next);
          },
        ),
      ),
    );
  }

  void _openCart() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CartScreen(
          items: _cart,
          onChangeQty: _changeCartQty,
          onClear: _clearCart,
          onSubmitOrder: _submitOrder,
        ),
      ),
    );
  }

  void _openOrders() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => OrdersScreen(orders: _orders)),
    );
  }

  void _openFavorites() {
    final favDishes = kDishes.where((d) => _favoriteIds.contains(d.id)).toList();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FavoritesScreen(
          dishes: favDishes,
          onOpenDish: (dish) {
            Navigator.of(context).pop();
            _openDishDetail(dish);
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredDishes;
    return Scaffold(
      key: _scaffoldKey,
      drawer: AppDrawer(
        ordersCount: _orders.length,
        cartCount: _cartCount,
        favoritesCount: _favoriteIds.length,
        onSelectMenu: () => Navigator.of(context).pop(),
        onSelectOrders: () {
          Navigator.of(context).pop();
          _openOrders();
        },
        onSelectCart: () {
          Navigator.of(context).pop();
          _openCart();
        },
        onSelectFavorites: () {
          Navigator.of(context).pop();
          _openFavorites();
        },
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F5F2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        centerTitle: true,
        title: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: _selectedCity,
            icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1D1D1F),
            ),
            items: kCities.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (val) {
              if (val != null) setState(() => _selectedCity = val);
            },
          ),
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: _openCart,
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 6,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: const BoxDecoration(color: accent, shape: BoxShape.circle),
                    child: Text(
                      '$_cartCount',
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          const Row(
            children: [
              Icon(Icons.circle, size: 8, color: accent),
              SizedBox(width: 6),
              Text(
                'ТОКИО БОКС',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: accent, letterSpacing: 0.6),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Что закажем?',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _searchQuery = val),
            decoration: InputDecoration(
              hintText: 'Поиск по меню...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE8E3DC)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE8E3DC)),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _CategoryChip(id: 'all', label: 'Все', icon: Icons.room_service_outlined, selected: _selectedCategory == 'all', onTap: (id) => setState(() => _selectedCategory = id)),
              _CategoryChip(id: 'rolls', label: 'Роллы', icon: Icons.rice_bowl_outlined, selected: _selectedCategory == 'rolls', onTap: (id) => setState(() => _selectedCategory = id)),
              _CategoryChip(id: 'wok', label: 'Вок', icon: Icons.ramen_dining_outlined, selected: _selectedCategory == 'wok', onTap: (id) => setState(() => _selectedCategory = id)),
              _CategoryChip(id: 'soups', label: 'Супы', icon: Icons.soup_kitchen_outlined, selected: _selectedCategory == 'soups', onTap: (id) => setState(() => _selectedCategory = id)),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                kCategoryTitles[_selectedCategory] ?? 'Популярные позиции',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
              Text(
                '${items.length} поз.',
                style: const TextStyle(fontSize: 13, color: Color(0xFF6E6E73)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE8E3DC)),
              ),
              child: Column(
                children: [
                  const Text('Ничего не найдено', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                        _selectedCategory = 'all';
                      });
                    },
                    child: const Text('Показать всё меню'),
                  ),
                ],
              ),
            )
          else
            ...items.map(
              (dish) => DishCard(
                dish: dish,
                isFavorite: _favoriteIds.contains(dish.id),
                onTap: () => _openDishDetail(dish),
                onToggleFavorite: () => _toggleFavorite(dish.id),
                onAddToCart: () => _addDishToCart(dish),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String id;
  final String label;
  final IconData icon;
  final bool selected;
  final ValueChanged<String> onTap;

  const _CategoryChip({
    required this.id,
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFE85D2A);
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(id),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFDECE5) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? accent : Colors.transparent, width: 1.5),
          ),
          child: Column(
            children: [
              Icon(icon, color: selected ? accent : const Color(0xFF6E6E73)),
              const SizedBox(height: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected ? accent : const Color(0xFF6E6E73),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
