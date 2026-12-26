class DishReview {
  final String author;
  final String date;
  final int rating;
  final String text;

  const DishReview({
    required this.author,
    required this.date,
    required this.rating,
    required this.text,
  });
}

class Dish {
  final String id;
  final String category;
  final String name;
  final int price;
  final double rating;
  final int reviewsCount;
  final String time;
  final String weight;
  final String image;
  final String description;
  final List<DishReview> reviews;

  const Dish({
    required this.id,
    required this.category,
    required this.name,
    required this.price,
    required this.rating,
    required this.reviewsCount,
    required this.time,
    required this.weight,
    required this.image,
    required this.description,
    required this.reviews,
  });
}

class AddonItem {
  final String id;
  final String name;
  final String subtitle;
  final int price;
  final String shortLetter;

  const AddonItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.shortLetter,
  });
}

class CartItem {
  final String id;
  final String name;
  final int price;
  int qty;
  final String? image;
  final String shortLetter;
  final bool isAddon;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    this.qty = 1,
    this.image,
    required this.shortLetter,
    this.isAddon = false,
  });
}

class OrderLine {
  final String name;
  final int qty;
  final int price;

  const OrderLine({
    required this.name,
    required this.qty,
    required this.price,
  });
}

class OrderRecord {
  final String id;
  final String date;
  final String status;
  final String city;
  final List<OrderLine> items;
  final int total;

  const OrderRecord({
    required this.id,
    required this.date,
    required this.status,
    required this.city,
    required this.items,
    required this.total,
  });
}
