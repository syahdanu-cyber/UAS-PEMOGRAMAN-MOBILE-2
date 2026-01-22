# POSTMAN COLLECTION SETUP GUIDE

## 📋 Informasi Supabase

```
URL: https://fyafxomdfsidrrmoblyz.supabase.co
API Key (Anon): sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-
```

---

## 🚀 CARA IMPORT COLLECTION KE POSTMAN

### Step 1: Buka Postman
1. Buka aplikasi Postman
2. Di menu utama, klik **File** → **Import**

### Step 2: Import Collection
1. Pilih **Upload Files**
2. Navigasi ke file **Postman_Collection.json**
3. Klik **Import**

### Step 3: Collection Sudah Siap
- Collection akan muncul di sidebar kiri dengan nama **"Food Delivery App - Supabase API"**
- Semua endpoint sudah tersedia dengan format yang benar

---

## 📡 STRUKTUR COLLECTION

### 1. **Authentication** (Auth)
- Get Current User
- Sign Up (Register)
- Sign In (Login)

### 2. **Users** (User Management)
- Get All Users
- Get User by ID
- Create User
- Update User

### 3. **Restaurants** (Restaurant Listing)
- Get All Restaurants
- Get Restaurant by ID
- Get Restaurants with Rating Filter
- Get Restaurants by City

### 4. **Categories** (Food Categories)
- Get All Categories

### 5. **Food Items** (Menu Items)
- Get All Food Items
- Get Food Items by Restaurant
- Get Food Items by Category
- Get Popular Food Items

### 6. **Addresses** (Delivery Addresses)
- Get User Addresses
- Get Primary Address
- Create Address
- Update Address

### 7. **Orders** (Order Management)
- Get User Orders
- Get Order by ID
- Get Orders by Status
- Create Order
- Update Order Status

### 8. **Order Items** (Order Details)
- Get Order Items
- Create Order Item

### 9. **Cart Items** (Shopping Cart)
- Get User Cart
- Get Cart Items by Restaurant
- Add to Cart
- Update Cart Item
- Remove from Cart
- Clear Cart

### 10. **Reviews** (Food Reviews)
- Get Food Reviews
- Get User Reviews
- Create Review

### 11. **User Settings** (Preferences)
- Get User Settings
- Update User Settings

---

## 🔑 AUTHENTICATION SETUP

### Untuk request yang memerlukan JWT Token:

1. **Jalankan "Sign In" endpoint** untuk mendapatkan token
2. **Copy access_token** dari response
3. **Set variable JWT_TOKEN**:
   - Klik tab **Variables** di collection
   - Paste token di kolom "JWT_TOKEN"
4. **Gunakan token** di endpoint yang memerlukan auth

---

## 💡 CONTOH PENGGUNAAN ENDPOINT

### A. Get All Restaurants
```
Method: GET
URL: https://fyafxomdfsidrrmoblyz.supabase.co/rest/v1/restaurants
Header:
  - apikey: sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-
```

**Response:**
```json
[
  {
    "id": "770e8400-e29b-41d4-a716-446655440001",
    "name": "Mie Goreng Jaya",
    "rating": 4.7,
    "city": "Jakarta",
    ...
  }
]
```

---

### B. Get Food Items by Restaurant
```
Method: GET
URL: https://fyafxomdfsidrrmoblyz.supabase.co/rest/v1/food_items?restaurant_id=eq.770e8400-e29b-41d4-a716-446655440001
Header:
  - apikey: sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-
```

---

### C. Create Order
```
Method: POST
URL: https://fyafxomdfsidrrmoblyz.supabase.co/rest/v1/orders
Header:
  - apikey: sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-
  - Content-Type: application/json

Body (JSON):
{
  "id": "unique-uuid",
  "order_number": "ORD-2024-00099",
  "user_id": "550e8400-e29b-41d4-a716-446655440001",
  "restaurant_id": "770e8400-e29b-41d4-a716-446655440001",
  "delivery_address_id": "990e8400-e29b-41d4-a716-446655440001",
  "status": "pending",
  "subtotal": 100000,
  "delivery_fee": 15000,
  "total_amount": 115000,
  "payment_status": "pending",
  "payment_method": "credit_card"
}
```

---

### D. Add to Cart
```
Method: POST
URL: https://fyafxomdfsidrrmoblyz.supabase.co/rest/v1/cart_items
Header:
  - apikey: sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-
  - Content-Type: application/json

Body (JSON):
{
  "id": "unique-uuid",
  "user_id": "550e8400-e29b-41d4-a716-446655440001",
  "restaurant_id": "770e8400-e29b-41d4-a716-446655440001",
  "food_item_id": "880e8400-e29b-41d4-a716-446655440001",
  "quantity": 2,
  "special_instructions": "No onions"
}
```

---

## 📊 DATA YANG TERSEDIA

### Users (5 data)
| Email | Name | ID |
|-------|------|-----|
| ahmad@email.com | Ahmad Riyadi | 550e8400-e29b-41d4-a716-446655440001 |
| siti@email.com | Siti Nurhaliza | 550e8400-e29b-41d4-a716-446655440002 |
| budi@email.com | Budi Santoso | 550e8400-e29b-41d4-a716-446655440003 |
| rina@email.com | Rina Wijaya | 550e8400-e29b-41d4-a716-446655440004 |
| doni@email.com | Doni Setiawan | 550e8400-e29b-41d4-a716-446655440005 |

### Restaurants (5 data)
| Name | Rating | ID |
|------|--------|-----|
| Mie Goreng Jaya | 4.7 | 770e8400-e29b-41d4-a716-446655440001 |
| Burger King Delux | 4.5 | 770e8400-e29b-41d4-a716-446655440002 |
| Pizza House | 4.8 | 770e8400-e29b-41d4-a716-446655440003 |
| Seafood Paradise | 4.9 | 770e8400-e29b-41d4-a716-446655440004 |
| Nasi Goreng Kampung | 4.6 | 770e8400-e29b-41d4-a716-446655440005 |

### Categories (5 data)
| Name | ID |
|------|-----|
| Noodles | 110e8400-e29b-41d4-a716-446655440001 |
| Burgers | 110e8400-e29b-41d4-a716-446655440002 |
| Pizza | 110e8400-e29b-41d4-a716-446655440003 |
| Seafood | 110e8400-e29b-41d4-a716-446655440004 |
| Rice | 110e8400-e29b-41d4-a716-446655440005 |

### Food Items (14 data)
- Mie Goreng Biasa (35,000)
- Mie Goreng Seafood (45,000)
- Whopper Burger (52,000)
- Pizza Meat Lover (95,000)
- Udang Butter Garlic (125,000)
- Dan 9 item lainnya...

### Orders (5 data)
| Order Number | Status | Total |
|--------------|--------|-------|
| ORD-2024-00001 | delivered | 85,000 |
| ORD-2024-00002 | delivered | 208,000 |
| ORD-2024-00003 | on_the_way | 260,000 |
| ORD-2024-00004 | confirmed | 120,000 |
| ORD-2024-00005 | pending | 65,000 |

---

## 🔍 QUERY FILTERS (SUPABASE)

### Equal To
```
?field=eq.value
```

### Greater Than / Less Than
```
?price=gt.50000    (greater than)
?price=lt.100000   (less than)
?rating=gte.4.5    (greater than or equal)
```

### Order By
```
?order=name.asc     (ascending)
?order=rating.desc  (descending)
```

### Multiple Filters
```
?rating=gte.4.5&order=rating.desc&city=eq.Jakarta
```

---

## ⚠️ COMMON ISSUES & SOLUTIONS

### Issue 1: "401 Unauthorized"
**Solution:** API Key tidak valid
- Pastikan menggunakan API Key yang benar: `sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-`

### Issue 2: "404 Not Found"
**Solution:** Endpoint atau resource tidak ditemukan
- Pastikan UUID yang digunakan sudah benar
- Pastikan table sudah ter-create dengan data

### Issue 3: "RLS Policy Violation"
**Solution:** Akses ditolak karena RLS policies
- Gunakan JWT token yang benar untuk authenticated requests
- User hanya bisa akses data miliknya sendiri

### Issue 4: CORS Error
**Solution:** Browser blocking request
- Gunakan Postman app (bukan web version) untuk menghindari CORS
- Atau setup proxy di Postman settings

---

## 📝 TIPS & BEST PRACTICES

1. **Use Variables**: Gunakan {{BASE_URL}} dan {{API_KEY}} untuk reusability
2. **Save Responses**: Klik tombol "Save Response" untuk reference
3. **Use Pre-request Script**: Untuk generate UUID otomatis
4. **Environment**: Buat environment terpisah untuk Development dan Production
5. **Collections**: Organize requests dalam folders untuk clarity

---

## 🎯 QUICK START TESTING

### Test 1: Verify API Connection
```
GET {{BASE_URL}}/rest/v1/restaurants
Header: apikey={{API_KEY}}
```
✅ Jika berhasil, akan return list restaurants

### Test 2: Get Specific Data
```
GET {{BASE_URL}}/rest/v1/food_items?restaurant_id=eq.770e8400-e29b-41d4-a716-446655440001
Header: apikey={{API_KEY}}
```
✅ Jika berhasil, akan return food items dari restaurant tersebut

### Test 3: Create Data
```
POST {{BASE_URL}}/rest/v1/cart_items
Headers:
  - apikey={{API_KEY}}
  - Content-Type: application/json
Body: {...}
```
✅ Jika berhasil, akan return created item dengan ID

---

**Selamat testing API Food Delivery App Anda! 🎉**

Jika ada pertanyaan atau error, silakan report dengan menyertakan response error dari Postman.
