import 'package:uuid/uuid.dart';

class Order {
  final String id;
  final String orderNumber;
  final String? userId;
  final String? restaurantId;
  final String? deliveryAddressId;
  final String? paymentMethodId;
  
  // Status: 'pending', 'confirmed', 'preparing', 'on_the_way', 'delivered', 'cancelled'
  final String status;
  
  // Pricing
  final double subtotal;
  final double deliveryFee;
  final double discountAmount;
  final double totalAmount;
  
  // Payment
  final String paymentStatus; // 'pending', 'paid', 'failed'
  final String? paymentMethod;
  
  // Delivery
  final String? deliveryInstructions;
  final DateTime? estimatedDeliveryTime;
  final DateTime? actualDeliveryTime;
  
  // Driver
  final String? driverName;
  final String? driverPhone;
  final double? driverRating;
  
  final DateTime createdAt;
  final DateTime updatedAt;

  Order({
    String? id,
    required this.orderNumber,
    this.userId,
    this.restaurantId,
    this.deliveryAddressId,
    this.paymentMethodId,
    this.status = 'pending',
    required this.subtotal,
    this.deliveryFee = 0.0,
    this.discountAmount = 0.0,
    required this.totalAmount,
    this.paymentStatus = 'pending',
    this.paymentMethod,
    this.deliveryInstructions,
    this.estimatedDeliveryTime,
    this.actualDeliveryTime,
    this.driverName,
    this.driverPhone,
    this.driverRating,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_number': orderNumber,
      'user_id': userId,
      'restaurant_id': restaurantId,
      'delivery_address_id': deliveryAddressId,
      'payment_method_id': paymentMethodId,
      'status': status,
      'subtotal': subtotal,
      'delivery_fee': deliveryFee,
      'discount_amount': discountAmount,
      'total_amount': totalAmount,
      'payment_status': paymentStatus,
      'payment_method': paymentMethod,
      'delivery_instructions': deliveryInstructions,
      'estimated_delivery_time': estimatedDeliveryTime?.toIso8601String(),
      'actual_delivery_time': actualDeliveryTime?.toIso8601String(),
      'driver_name': driverName,
      'driver_phone': driverPhone,
      'driver_rating': driverRating,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'],
      orderNumber: json['order_number'],
      userId: json['user_id'],
      restaurantId: json['restaurant_id'],
      deliveryAddressId: json['delivery_address_id'],
      paymentMethodId: json['payment_method_id'],
      status: json['status'] ?? 'pending',
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryFee: (json['delivery_fee'] as num?)?.toDouble() ?? 0.0,
      discountAmount: (json['discount_amount'] as num?)?.toDouble() ?? 0.0,
      totalAmount: (json['total_amount'] as num).toDouble(),
      paymentStatus: json['payment_status'] ?? 'pending',
      paymentMethod: json['payment_method'],
      deliveryInstructions: json['delivery_instructions'],
      estimatedDeliveryTime: json['estimated_delivery_time'] != null
          ? DateTime.parse(json['estimated_delivery_time'])
          : null,
      actualDeliveryTime: json['actual_delivery_time'] != null
          ? DateTime.parse(json['actual_delivery_time'])
          : null,
      driverName: json['driver_name'],
      driverPhone: json['driver_phone'],
      driverRating: (json['driver_rating'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Order copyWith({
    String? id,
    String? orderNumber,
    String? userId,
    String? restaurantId,
    String? deliveryAddressId,
    String? paymentMethodId,
    String? status,
    double? subtotal,
    double? deliveryFee,
    double? discountAmount,
    double? totalAmount,
    String? paymentStatus,
    String? paymentMethod,
    String? deliveryInstructions,
    DateTime? estimatedDeliveryTime,
    DateTime? actualDeliveryTime,
    String? driverName,
    String? driverPhone,
    double? driverRating,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      userId: userId ?? this.userId,
      restaurantId: restaurantId ?? this.restaurantId,
      deliveryAddressId: deliveryAddressId ?? this.deliveryAddressId,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      status: status ?? this.status,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      discountAmount: discountAmount ?? this.discountAmount,
      totalAmount: totalAmount ?? this.totalAmount,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      deliveryInstructions:
          deliveryInstructions ?? this.deliveryInstructions,
      estimatedDeliveryTime:
          estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      actualDeliveryTime: actualDeliveryTime ?? this.actualDeliveryTime,
      driverName: driverName ?? this.driverName,
      driverPhone: driverPhone ?? this.driverPhone,
      driverRating: driverRating ?? this.driverRating,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
