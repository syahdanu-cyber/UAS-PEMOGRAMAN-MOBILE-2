class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String category;
  final String restaurant;
  final bool isFavorite;
  final int quantity;

  FoodItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.rating = 4.5,
    this.reviews = 100,
    this.category = 'Food',
    this.restaurant = 'Restaurant',
    this.isFavorite = false,
    this.quantity = 1,
  });

  FoodItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviews,
    String? category,
    String? restaurant,
    bool? isFavorite,
    int? quantity,
  }) {
    return FoodItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      category: category ?? this.category,
      restaurant: restaurant ?? this.restaurant,
      isFavorite: isFavorite ?? this.isFavorite,
      quantity: quantity ?? this.quantity,
    );
  }

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] is int) ? (json['price'] as int).toDouble() : (json['price'] ?? 0.0),
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] is int) ? (json['rating'] as int).toDouble() : (json['rating'] ?? 4.5),
      reviews: json['reviews'] ?? 100,
      category: json['category'] ?? 'Food',
      restaurant: json['restaurant'] ?? 'Restaurant',
      isFavorite: json['isFavorite'] ?? false,
      quantity: json['quantity'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviews': reviews,
      'category': category,
      'restaurant': restaurant,
      'isFavorite': isFavorite,
      'quantity': quantity,
    };
  }
}

class Restaurant {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String address;
  final String deliveryTime;
  final double deliveryFee;
  final List<String> categories;
  final bool isFavorite;

  Restaurant({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.rating = 4.5,
    this.reviews = 100,
    this.address = '',
    this.deliveryTime = '20-30 min',
    this.deliveryFee = 2.0,
    this.categories = const [],
    this.isFavorite = false,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] is int) ? (json['rating'] as int).toDouble() : (json['rating'] ?? 4.5),
      reviews: json['reviews'] ?? 100,
      address: json['address'] ?? '',
      deliveryTime: json['deliveryTime'] ?? '20-30 min',
      deliveryFee: (json['deliveryFee'] is int) ? (json['deliveryFee'] as int).toDouble() : (json['deliveryFee'] ?? 2.0),
      categories: (json['categories'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviews': reviews,
      'address': address,
      'deliveryTime': deliveryTime,
      'deliveryFee': deliveryFee,
      'categories': categories,
      'isFavorite': isFavorite,
    };
  }
}

class CartItem {
  final FoodItem food;
  int quantity;
  final List<String> extras;
  final String notes;

  CartItem({
    required this.food,
    this.quantity = 1,
    this.extras = const [],
    this.notes = '',
  });

  double get totalPrice => food.price * quantity;
}

class OrderItem {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final DateTime orderDate;
  final String deliveryAddress;
  final String restaurantName;

  OrderItem({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    required this.deliveryAddress,
    required this.restaurantName,
  });
}
