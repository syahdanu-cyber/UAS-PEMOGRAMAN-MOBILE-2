# 🍽️ Supabase Food Ordering API

Project ini adalah **backend REST API** berbasis **Supabase (PostgreSQL + Auth + Storage)** yang digunakan untuk aplikasi pemesanan makanan. API ini menyediakan autentikasi pengguna, manajemen restoran & menu, pemesanan, rating, serta optimasi performa database.

---

## 🚀 Fitur Utama

* 🔐 **Authentication** (Email/Password via Supabase Auth)
* 🏪 **Manajemen Restoran**
* 🍜 **Manajemen Menu / Food Items**
* 🛒 **Order & Order Items**
* ⭐ **Rating & Review (Restaurant & Food)**
* ⚙️ **Database Function & Trigger (PostgreSQL)**
* 🔎 **REST API (PostgREST)**
* 📊 **Performance & Security Monitoring (Supabase Dashboard)**

---

## 🧱 Teknologi yang Digunakan

* **Supabase** (PostgreSQL, Auth, REST API)
* **PostgreSQL Functions & Triggers**
* **Postman** (API Testing)
* **Client Support**: JavaScript, Flutter, Python

---

## 🗂️ Arsitektur Database

Struktur database dirancang relasional dan terintegrasi dengan Supabase Auth.

### Tabel Utama:

* `auth.users` → User Authentication
* `users` → Profil user aplikasi
* `restaurants` → Data restoran
* `food_items` → Menu makanan
* `orders` → Data pesanan
* `order_items` → Detail item pesanan
* `restaurant_reviews` → Rating restoran
* `food_reviews` → Rating makanan

📌 Relasi utama:

* 1 User → Banyak Order
* 1 Restaurant → Banyak Food Items
* 1 Order → Banyak Order Items

---

## 🖼️ Visualisasi Skema Database

> Tampilan **Schema Visualizer** di Supabase

![Schema Visualizer](./images/schema-visualizer.png)

---

## 🔐 Authentication

Supabase Auth digunakan untuk menangani login & register pengguna.

Fitur:

* Email & Password
* Manajemen user langsung dari Dashboard
* UID otomatis terhubung ke database

![Authentication Users](./images/auth-users.png)

---

## 🌐 Contoh REST API Endpoint

### Get Food Items by Restaurant ID

```
GET /rest/v1/food_items?restaurant_id=eq.{restaurant_id}
```

**Headers:**

```
Content-Type: application/json
apikey: YOUR_SUPABASE_API_KEY
```

**Response:**

```json
{
  "id": "UUID",
  "name": "Mie Goreng Biasa",
  "price": 35000,
  "rating": 4.7,
  "is_available": true
}
```

📸 Contoh pengujian API menggunakan Postman:

![Postman API Test](./images/postman-api.png)

---

## ⚙️ Database Functions & Triggers

Beberapa function penting:

* `place_order()` → membuat order + order items
* `generate_order_number()` → auto-generate nomor pesanan
* `update_restaurant_rating()` → update rating restoran
* `update_food_item_rating()` → update rating menu

Trigger digunakan untuk:

* Auto update `updated_at`
* Kalkulasi rating real-time

---

## 📊 Performance & Security Monitoring

Supabase menyediakan monitoring otomatis:

* ⚠️ Security Issues
* 🐢 Slow Queries
* 🔍 Role & Search Path Check

![Performance Dashboard](./images/performance-dashboard.png)

---

## 🧪 Testing

* Manual testing menggunakan **Postman**
* Monitoring query dengan **Supabase Performance Panel**

---

## 📦 Cara Menjalankan Project

1. Buat project di **Supabase**
2. Import schema & function SQL
3. Atur **API Key & URL**
4. Test endpoint menggunakan Postman / Frontend App

---

## 📌 Catatan Penting

* Aktifkan **Row Level Security (RLS)** untuk production
* Gunakan **service role key** hanya di backend
* Optimasi function dengan `SET search_path`

---

## 👨‍💻 Author

**M SyahDanu Al Ghifary**
Teknik Informatika

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/31e4df7a-92df-4b96-bf72-18255cbd7c98" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/a6369ba3-9363-4620-b417-02e1f1a0aa5c" />
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/621d557e-0e95-4c07-94f4-40656b0bca24" />

