import 'package:uuid/uuid.dart';

class CartItem {
  final String id;
  final String userId;
  final String foodItemId;
  final String restaurantId;
  final int quantity;
  final String? specialInstructions;
  final DateTime createdAt;
  final DateTime updatedAt;

  CartItem({
    String? id,
    required this.userId,
    required this.foodItemId,
    required this.restaurantId,
    this.quantity = 1,
    this.specialInstructions,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'food_item_id': foodItemId,
      'restaurant_id': restaurantId,
      'quantity': quantity,
      'special_instructions': specialInstructions,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'],
      userId: json['user_id'],
      foodItemId: json['food_item_id'],
      restaurantId: json['restaurant_id'],
      quantity: json['quantity'] ?? 1,
      specialInstructions: json['special_instructions'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  CartItem copyWith({
    String? id,
    String? userId,
    String? foodItemId,
    String? restaurantId,
    int? quantity,
    String? specialInstructions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      foodItemId: foodItemId ?? this.foodItemId,
      restaurantId: restaurantId ?? this.restaurantId,
      quantity: quantity ?? this.quantity,
      specialInstructions: specialInstructions ?? this.specialInstructions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
