import 'package:uuid/uuid.dart';

class Restaurant {
  final String id;
  final String name;
  final String? description;
  final String? imageUrl;
  final String? coverImageUrl;
  final double rating;
  final int totalReviews;
  final String address;
  final double? latitude;
  final double? longitude;
  final String? phoneNumber;
  final String? email;
  final int deliveryTimeMin;
  final int deliveryTimeMax;
  final double deliveryFee;
  final double minimumOrder;
  final bool isOpen;
  final String? openingTime;
  final String? closingTime;
  final bool isFeatured;
  final DateTime createdAt;
  final DateTime updatedAt;

  Restaurant({
    String? id,
    required this.name,
    this.description,
    this.imageUrl,
    this.coverImageUrl,
    this.rating = 0.0,
    this.totalReviews = 0,
    required this.address,
    this.latitude,
    this.longitude,
    this.phoneNumber,
    this.email,
    this.deliveryTimeMin = 20,
    this.deliveryTimeMax = 30,
    this.deliveryFee = 0.0,
    this.minimumOrder = 0.0,
    this.isOpen = true,
    this.openingTime,
    this.closingTime,
    this.isFeatured = false,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'image_url': imageUrl,
      'cover_image_url': coverImageUrl,
      'rating': rating,
      'total_reviews': totalReviews,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
      'phone_number': phoneNumber,
      'email': email,
      'delivery_time_min': deliveryTimeMin,
      'delivery_time_max': deliveryTimeMax,
      'delivery_fee': deliveryFee,
      'minimum_order': minimumOrder,
      'is_open': isOpen,
      'opening_time': openingTime,
      'closing_time': closingTime,
      'is_featured': isFeatured,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Restaurant.fromJson(Map<String, dynamic> json) {
    return Restaurant(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      imageUrl: json['image_url'],
      coverImageUrl: json['cover_image_url'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      totalReviews: json['total_reviews'] ?? 0,
      address: json['address'],
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      phoneNumber: json['phone_number'],
      email: json['email'],
      deliveryTimeMin: json['delivery_time_min'] ?? 20,
      deliveryTimeMax: json['delivery_time_max'] ?? 30,
      deliveryFee: (json['delivery_fee'] as num?)?.toDouble() ?? 0.0,
      minimumOrder: (json['minimum_order'] as num?)?.toDouble() ?? 0.0,
      isOpen: json['is_open'] ?? true,
      openingTime: json['opening_time'],
      closingTime: json['closing_time'],
      isFeatured: json['is_featured'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Restaurant copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? coverImageUrl,
    double? rating,
    int? totalReviews,
    String? address,
    double? latitude,
    double? longitude,
    String? phoneNumber,
    String? email,
    int? deliveryTimeMin,
    int? deliveryTimeMax,
    double? deliveryFee,
    double? minimumOrder,
    bool? isOpen,
    String? openingTime,
    String? closingTime,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Restaurant(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      rating: rating ?? this.rating,
      totalReviews: totalReviews ?? this.totalReviews,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      deliveryTimeMin: deliveryTimeMin ?? this.deliveryTimeMin,
      deliveryTimeMax: deliveryTimeMax ?? this.deliveryTimeMax,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      minimumOrder: minimumOrder ?? this.minimumOrder,
      isOpen: isOpen ?? this.isOpen,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
