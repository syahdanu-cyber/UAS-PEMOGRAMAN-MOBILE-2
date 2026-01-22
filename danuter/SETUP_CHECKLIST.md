# SETUP CHECKLIST - INTEGRASI DATABASE SUPABASE

## ✅ SUDAH SELESAI

### 1. ✅ Database Schema
- [x] SQL script lengkap sudah disiapkan
- [x] 20 tables dengan relationships
- [x] RLS policies sudah configured
- [x] Indexes untuk performance
- [x] Sample data included

### 2. ✅ Dart Models Created
- [x] `user_model.dart` - User authentication & profile
- [x] `restaurant_model.dart` - Restaurant data
- [x] `food_item_model.dart` - Menu items
- [x] `category_model.dart` - Food categories
- [x] `cart_item_model.dart` - Shopping cart
- [x] `address_model.dart` - Delivery addresses
- [x] `order_model.dart` - Order tracking

### 3. ✅ Authentication Integration
- [x] `auth_service.dart` - Register, Login, Logout
- [x] Sign Up screen dengan Supabase
- [x] Sign In screen dengan Supabase
- [x] Forgot Password dengan Supabase
- [x] Semua dalam Bahasa Indonesia ✅

---

## ⏭️ NEXT STEPS (Penting!)

### STEP 1: Setup Supabase Project (5-10 menit)
1. Buka https://supabase.com
2. Login atau buat akun
3. Buat project baru
4. Copy credentials (URL dan anon key) yang sudah ada di `main.dart`

### STEP 2: Jalankan SQL Schema di Supabase (5 menit)
1. Buka Supabase Dashboard → SQL Editor
2. Copy semua SQL dari file `pubspec.yaml` atau dokumentasi
3. Paste ke SQL Editor
4. Click "RUN"
5. Tunggu sampai selesai (akan ada pesan "Schema Created Successfully")

### STEP 3: Tambah Dependencies ke pubspec.yaml
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Existing
  cached_network_image: ^3.3.1
  url_launcher: ^6.2.4
  
  # TAMBAHKAN INI:
  supabase_flutter: ^2.3.4
  uuid: ^4.0.0  # Untuk generate UUID
```

### STEP 4: Update API Service
Buat file baru: `lib/services/database_service.dart`
```dart
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/food_item_model.dart';
import '../models/restaurant_model.dart';

class DatabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // Fetch restaurants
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
      throw Exception('Gagal mengambil restaurant: $e');
    }
  }

  // Fetch food items by restaurant
  Future<List<FoodItemModel>> getFoodItemsByRestaurant(String restaurantId) async {
    try {
      final response = await _client
          .from('food_items')
          .select()
          .eq('restaurant_id', restaurantId);
      
      return (response as List)
          .map((e) => FoodItemModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception('Gagal mengambil menu: $e');
    }
  }
}
```

### STEP 5: Connect Home Screen to Database
Update `lib/screens/home/home_screen.dart`:
```dart
// Tambahkan di class
final _dbService = DatabaseService();

// Di getFeaturedRestaurants()
Future<void> _loadRestaurants() async {
  try {
    final restaurants = await _dbService.getRestaurants();
    setState(() {
      _restaurants = restaurants;
      _isLoading = false;
    });
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(e.toString())),
    );
  }
}

// Di initState()
@override
void initState() {
  super.initState();
  _loadRestaurants();
}
```

### STEP 6: Create Repository Classes (Recommended)
```
lib/repositories/
  ├── restaurant_repository.dart
  ├── food_repository.dart
  ├── cart_repository.dart
  ├── order_repository.dart
  └── user_repository.dart
```

### STEP 7: Test Integrasi
1. Run aplikasi
2. Verify data dari Supabase tampil di home screen
3. Test register/login dengan Supabase
4. Check di Supabase Dashboard apakah data tersimpan

---

## 📋 DATABASE STRUCTURE SUMMARY

### Tables & Purposes:
```
AUTHENTICATION
  - users → User profiles
  - user_settings → App preferences

CONTENT
  - restaurants → Restaurant info
  - categories → Food categories
  - food_items → Menu items
  - food_extras → Add-ons (extra cheese, etc)

SHOPPING
  - cart → Shopping cart items
  - cart_extras → Cart item add-ons

CHECKOUT & ORDERS
  - orders → Order details
  - order_items → Items dalam order
  - order_item_extras → Add-ons dalam order
  - addresses → Delivery addresses
  - payment_methods → Payment info

REVIEWS & RATINGS
  - reviews → Reviews dari users
  
PROMOTIONS
  - vouchers → Discount codes
  - user_vouchers → User's vouchers
  
OTHER
  - favorite_restaurants → Favorite restaurants
  - favorites → Favorite food items
  - notifications → In-app notifications
```

---

## 🔐 ROW LEVEL SECURITY (RLS)

Database sudah configured dengan RLS policies:
- ✅ Users hanya bisa akses data mereka sendiri
- ✅ Public read untuk restaurants dan food items
- ✅ Protected write operations

**Pastikan dalam setup Supabase:**
- Enable "Auth" di Authentication
- Configure "Email Auth"
- Set session timeout (optional)

---

## ⚙️ CONFIGURATION

### main.dart Sudah Benar:
```dart
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://fyafxomdfsidrrmoblyz.supabase.co',
    anonKey: 'sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-',
  );
  runApp(const MyApp());
}
```

**⚠️ PENTING**: Jangan commit credentials ke GitHub!
- Buat `.env` file untuk production
- Gunakan flutter_dotenv package

---

## 📊 DATA FLOW DIAGRAM

```
User Registration
  ↓
auth_service.register() → Supabase Auth
  ↓
users table insert
  ↓
Sign In Screen ✅

Home Screen
  ↓
DatabaseService.getRestaurants()
  ↓
Supabase (restaurants table)
  ↓
Display Restaurants & Food Items

Add to Cart
  ↓
DatabaseService.addToCart()
  ↓
Supabase (cart table)
  ↓
Checkout Screen

Place Order
  ↓
DatabaseService.placeOrder()
  ↓
Supabase (orders + order_items)
  ↓
Order Confirmation Screen
  ↓
Order Tracking (Real-time subscription)
```

---

## 🚀 DEPLOYMENT CHECKLIST

- [ ] SQL script dijalankan di Supabase
- [ ] `uuid` package ditambah ke pubspec.yaml
- [ ] `DatabaseService` dibuat
- [ ] Home screen diconnect ke database
- [ ] Cart functionality ditest
- [ ] Checkout flow ditest
- [ ] Order tracking ditest
- [ ] Review/rating ditest
- [ ] Error handling untuk semua operations
- [ ] Loading states ditambahkan
- [ ] RLS policies diverify
- [ ] Credentials disimpan aman (env file)

---

## 📱 SCREENS YANG PERLU UPDATE

### Priority High 🔴
1. **Home Screen** - Fetch restaurants & popular foods
2. **Restaurant Detail** - Fetch menu items
3. **Checkout** - Save order to database
4. **Order Tracking** - Real-time order status

### Priority Medium 🟡
5. **Cart** - Load/save cart items
6. **Profile** - Load/update user info
7. **Search** - Search foods & restaurants
8. **Reviews** - Load and save reviews

### Priority Low 🟢
9. **Favorites** - Load/save favorites
10. **Address** - Load/save addresses
11. **Payment Methods** - Load/save payment methods

---

## 🐛 TROUBLESHOOTING

### Error: "Undefined name 'Supabase'"
→ Pastikan import sudah ada: `import 'package:supabase_flutter/supabase_flutter.dart';`

### Error: "Connection refused"
→ Periksa URL dan anonKey di main.dart

### Error: "Row-level security violation"
→ Setup RLS policies di Supabase (sudah ada di SQL script)

### Error: "Table 'restaurants' does not exist"
→ Jalankan SQL script lagi di Supabase SQL Editor

---

## 📚 RESOURCES

- Supabase Documentation: https://supabase.com/docs
- supabase_flutter Package: https://pub.dev/packages/supabase_flutter
- Flutter Best Practices: https://flutter.dev/docs/development/best-practices

---

## 💡 PRO TIPS

1. **Real-time Updates**: Gunakan `stream()` untuk real-time data:
   ```dart
   Supabase.instance.client
     .from('orders')
     .stream(primaryKey: ['id'])
     .eq('user_id', userId)
     .listen((data) {
       // Handle real-time updates
     });
   ```

2. **Offline Support**: Implement local caching dengan SharedPreferences

3. **Error Handling**: Selalu wrap Supabase calls dalam try-catch

4. **Performance**: Gunakan pagination untuk large datasets:
   ```dart
   .range(0, 10) // First 10 items
   ```

5. **Testing**: Setup test database terpisah di Supabase

---

**Database Schema Status: ✅ PRODUCTION READY**

Semua sudah siap untuk development! Lanjutkan dengan step-step di atas.
