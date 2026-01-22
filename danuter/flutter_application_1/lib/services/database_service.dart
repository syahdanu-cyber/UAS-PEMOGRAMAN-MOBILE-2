import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/restaurant_model.dart';
import '../models/food_item_model.dart';
import '../models/category_model.dart';
import '../models/address_model.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';

class DatabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // ============================================
  // RESTAURANTS
  // ============================================

  // Get all restaurants
  Future<List<Restaurant>> getRestaurants() async {
    try {
      final response = await _client
          .from('restaurants')
          .select()
          .order('rating', ascending: false);

      return (response as List)
          .map((e) => Restaurant.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil restoran: $e');
    }
  }

  // Get featured restaurants
  Future<List<Restaurant>> getFeaturedRestaurants() async {
    try {
      final response = await _client
          .from('restaurants')
          .select()
          .eq('is_featured', true)
          .eq('is_open', true)
          .order('rating', ascending: false);

      return (response as List)
          .map((e) => Restaurant.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil restoran featured: $e');
    }
  }

  // Get restaurant by ID
  Future<Restaurant> getRestaurantById(String restaurantId) async {
    try {
      final response = await _client
          .from('restaurants')
          .select()
          .eq('id', restaurantId)
          .single();

      return Restaurant.fromJson(response);
    } catch (e) {
      throw Exception('Gagal mengambil detail restoran: $e');
    }
  }

  // Search restaurants
  Future<List<Restaurant>> searchRestaurants(String query) async {
    try {
      final response = await _client
          .from('restaurants')
          .select()
          .ilike('name', '%$query%')
          .order('rating', ascending: false);

      return (response as List)
          .map((e) => Restaurant.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mencari restoran: $e');
    }
  }

  // ============================================
  // FOOD ITEMS
  // ============================================

  // Get food items by restaurant
  Future<List<FoodItemModel>> getFoodItemsByRestaurant(
      String restaurantId) async {
    try {
      final response = await _client
          .from('food_items')
          .select()
          .eq('restaurant_id', restaurantId)
          .eq('is_available', true)
          .order('is_popular', ascending: false);

      return (response as List)
          .map((e) => FoodItemModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil menu: $e');
    }
  }

  // Get popular food items
  Future<List<FoodItemModel>> getPopularFoodItems({int limit = 10}) async {
    try {
      final response = await _client
          .from('food_items')
          .select()
          .eq('is_popular', true)
          .eq('is_available', true)
          .order('rating', ascending: false)
          .limit(limit);

      return (response as List)
          .map((e) => FoodItemModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil makanan populer: $e');
    }
  }

  // Get food item by ID
  Future<FoodItemModel> getFoodItemById(String foodItemId) async {
    try {
      final response = await _client
          .from('food_items')
          .select()
          .eq('id', foodItemId)
          .single();

      return FoodItemModel.fromJson(response);
    } catch (e) {
      throw Exception('Gagal mengambil detail makanan: $e');
    }
  }

  // Search food items
  Future<List<FoodItemModel>> searchFoodItems(String query) async {
    try {
      final response = await _client
          .from('food_items')
          .select()
          .ilike('name', '%$query%')
          .eq('is_available', true)
          .order('rating', ascending: false);

      return (response as List)
          .map((e) => FoodItemModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mencari makanan: $e');
    }
  }

  // ============================================
  // CATEGORIES
  // ============================================

  // Get all categories
  Future<List<Category>> getCategories() async {
    try {
      final response = await _client
          .from('categories')
          .select()
          .eq('is_active', true)
          .order('display_order', ascending: true);

      return (response as List)
          .map((e) => Category.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil kategori: $e');
    }
  }

  // ============================================
  // CART
  // ============================================

  // Get user cart
  Future<List<CartItem>> getCart(String userId) async {
    try {
      final response = await _client
          .from('cart')
          .select()
          .eq('user_id', userId);

      return (response as List)
          .map((e) => CartItem.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil keranjang: $e');
    }
  }

  // Add item to cart
  Future<CartItem> addToCart({
    required String userId,
    required String foodItemId,
    required String restaurantId,
    int quantity = 1,
    String? specialInstructions,
  }) async {
    try {
      final response = await _client.from('cart').insert({
        'user_id': userId,
        'food_item_id': foodItemId,
        'restaurant_id': restaurantId,
        'quantity': quantity,
        'special_instructions': specialInstructions,
      }).select().single();

      return CartItem.fromJson(response);
    } catch (e) {
      throw Exception('Gagal menambah ke keranjang: $e');
    }
  }

  // Update cart item quantity
  Future<void> updateCartItemQuantity(String cartId, int quantity) async {
    try {
      await _client.from('cart').update({'quantity': quantity}).eq(
          'id', cartId);
    } catch (e) {
      throw Exception('Gagal mengupdate keranjang: $e');
    }
  }

  // Remove item from cart
  Future<void> removeFromCart(String cartId) async {
    try {
      await _client.from('cart').delete().eq('id', cartId);
    } catch (e) {
      throw Exception('Gagal menghapus dari keranjang: $e');
    }
  }

  // Clear cart for user
  Future<void> clearCart(String userId) async {
    try {
      await _client.from('cart').delete().eq('user_id', userId);
    } catch (e) {
      throw Exception('Gagal menghapus keranjang: $e');
    }
  }

  // ============================================
  // ADDRESSES
  // ============================================

  // Get user addresses
  Future<List<Address>> getUserAddresses(String userId) async {
    try {
      final response = await _client
          .from('addresses')
          .select()
          .eq('user_id', userId)
          .order('is_default', ascending: false);

      return (response as List)
          .map((e) => Address.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil alamat: $e');
    }
  }

  // Add address
  Future<Address> addAddress({
    required String userId,
    required String addressType,
    required String fullAddress,
    double? latitude,
    double? longitude,
    bool isDefault = false,
  }) async {
    try {
      final response = await _client.from('addresses').insert({
        'user_id': userId,
        'address_type': addressType,
        'full_address': fullAddress,
        'latitude': latitude,
        'longitude': longitude,
        'is_default': isDefault,
      }).select().single();

      return Address.fromJson(response);
    } catch (e) {
      throw Exception('Gagal menambah alamat: $e');
    }
  }

  // Update address
  Future<void> updateAddress(String addressId, Map<String, dynamic> data) async {
    try {
      await _client.from('addresses').update(data).eq('id', addressId);
    } catch (e) {
      throw Exception('Gagal mengupdate alamat: $e');
    }
  }

  // Delete address
  Future<void> deleteAddress(String addressId) async {
    try {
      await _client.from('addresses').delete().eq('id', addressId);
    } catch (e) {
      throw Exception('Gagal menghapus alamat: $e');
    }
  }

  // ============================================
  // ORDERS
  // ============================================

  // Get user orders
  Future<List<Order>> getUserOrders(String userId) async {
    try {
      final response = await _client
          .from('orders')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return (response as List)
          .map((e) => Order.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil pesanan: $e');
    }
  }

  // Get order by ID
  Future<Order> getOrderById(String orderId) async {
    try {
      final response = await _client
          .from('orders')
          .select()
          .eq('id', orderId)
          .single();

      return Order.fromJson(response);
    } catch (e) {
      throw Exception('Gagal mengambil detail pesanan: $e');
    }
  }

  // Place order
  Future<String> placeOrder({
    required String userId,
    required String restaurantId,
    required String deliveryAddressId,
    required String paymentMethodId,
    required double subtotal,
    required double deliveryFee,
    required double totalAmount,
    String? deliveryInstructions,
  }) async {
    try {
      // Generate order number
      final timestamp = DateTime.now();
      final orderNumber =
          'ORD-${timestamp.year}${timestamp.month}${timestamp.day}-${DateTime.now().microsecond % 10000}';

      final response = await _client.from('orders').insert({
        'order_number': orderNumber,
        'user_id': userId,
        'restaurant_id': restaurantId,
        'delivery_address_id': deliveryAddressId,
        'payment_method_id': paymentMethodId,
        'subtotal': subtotal,
        'delivery_fee': deliveryFee,
        'total_amount': totalAmount,
        'delivery_instructions': deliveryInstructions,
        'status': 'pending',
        'payment_status': 'pending',
      }).select().single();

      return response['id'];
    } catch (e) {
      throw Exception('Gagal menempatkan pesanan: $e');
    }
  }

  // Update order status
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await _client
          .from('orders')
          .update({'status': status}).eq('id', orderId);
    } catch (e) {
      throw Exception('Gagal mengupdate status pesanan: $e');
    }
  }

  // Real-time order updates
  Stream<Order> watchOrder(String orderId) {
    return _client
        .from('orders')
        .stream(primaryKey: ['id'])
        .eq('id', orderId)
        .map((event) {
      if (event.isNotEmpty) {
        return Order.fromJson(event.first);
      }
      throw Exception('Pesanan tidak ditemukan');
    });
  }

  // ============================================
  // FAVORITES
  // ============================================

  // Add to favorites
  Future<void> addToFavorites(String userId, String foodItemId) async {
    try {
      await _client.from('favorites').insert({
        'user_id': userId,
        'food_item_id': foodItemId,
      });
    } catch (e) {
      throw Exception('Gagal menambah ke favorit: $e');
    }
  }

  // Remove from favorites
  Future<void> removeFromFavorites(String userId, String foodItemId) async {
    try {
      await _client
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('food_item_id', foodItemId);
    } catch (e) {
      throw Exception('Gagal menghapus dari favorit: $e');
    }
  }

  // Check if food item is favorite
  Future<bool> isFavorite(String userId, String foodItemId) async {
    try {
      final response = await _client
          .from('favorites')
          .select()
          .eq('user_id', userId)
          .eq('food_item_id', foodItemId);

      return response.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // ============================================
  // FAVORITE RESTAURANTS
  // ============================================

  // Add favorite restaurant
  Future<void> addFavoriteRestaurant(
      String userId, String restaurantId) async {
    try {
      await _client.from('favorite_restaurants').insert({
        'user_id': userId,
        'restaurant_id': restaurantId,
      });
    } catch (e) {
      throw Exception('Gagal menambah restoran favorit: $e');
    }
  }

  // Remove favorite restaurant
  Future<void> removeFavoriteRestaurant(
      String userId, String restaurantId) async {
    try {
      await _client
          .from('favorite_restaurants')
          .delete()
          .eq('user_id', userId)
          .eq('restaurant_id', restaurantId);
    } catch (e) {
      throw Exception('Gagal menghapus restoran favorit: $e');
    }
  }

  // Check if restaurant is favorite
  Future<bool> isFavoriteRestaurant(
      String userId, String restaurantId) async {
    try {
      final response = await _client
          .from('favorite_restaurants')
          .select()
          .eq('user_id', userId)
          .eq('restaurant_id', restaurantId);

      return response.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
