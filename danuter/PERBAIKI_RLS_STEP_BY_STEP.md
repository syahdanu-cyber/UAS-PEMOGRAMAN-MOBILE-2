# LANGKAH PERBAIKI RLS ERROR DI SUPABASE

## ❌ ERROR SAAT INI:
```
Exception: Gagal mendaftar. PostgrestException(message: new row violates 
row-level security policy for table 'users', code: 42501, details:, hint: null)
```

---

## ✅ SOLUSI: Setup RLS Policies di Supabase

### STEP 1: Buka Supabase Dashboard
1. Kunjungi: https://app.supabase.com
2. Login dengan email Anda
3. Pilih project "Food Delivery App"

### STEP 2: Buka SQL Editor
- Di sidebar kiri, klik **SQL Editor**
- Atau: **Authentication** → **Policies** (jika ada menu itu)

### STEP 3: Copy-Paste Script SQL
1. Buka file: **RLS_POLICIES.sql** (sudah dibuat untuk Anda)
2. Copy semua isi file tersebut
3. Paste di Supabase SQL Editor
4. Klik tombol **Run** atau **Execute**

### STEP 4: Verifikasi Policies
Jalankan query ini di SQL Editor untuk verifikasi:

```sql
SELECT 
  tablename,
  policyname,
  roles,
  permissive
FROM pg_policies 
WHERE schemaname = 'public'
ORDER BY tablename;
```

Harusnya muncul policies untuk: users, user_settings, cart, addresses, orders, favorites, reviews

### STEP 5: Enable RLS di Semua Tables (PENTING!)
- Klik **Table Editor** di sidebar
- Untuk setiap table di bawah ini:
  - Klik table name
  - Klik **Settings** (tab)
  - Scroll ke bawah, cari **Row Level Security (RLS)**
  - Toggle ke **ON/ENABLED**

Tables yang butuh RLS ENABLED:
- [ ] users
- [ ] user_settings
- [ ] cart
- [ ] addresses
- [ ] orders
- [ ] order_items
- [ ] favorites
- [ ] reviews
- [ ] restaurants
- [ ] food_items
- [ ] categories

### STEP 6: Test Registrasi Lagi
1. Kembali ke browser yang sedang menjalankan app (http://localhost:64452)
2. Refresh halaman (Ctrl+F5)
3. Coba register dengan data baru:
   - Nama Lengkap: test
   - Email: test123@gmail.com (gunakan email BARU)
   - Nomor Telepon: +62812345678 (optional)
   - Tanggal Lahir: 01/01/2000 (optional)
   - Kata Sandi: TestPass123!
   - Konfirmasi Kata Sandi: TestPass123!
   - Setuju Syarat & Ketentuan: ✓

4. Klik **Daftar**

Seharusnya sekarang:
- ✅ Akun berhasil dibuat
- ✅ User masuk table 'users' di Supabase
- ✅ User settings dibuat otomatis
- ✅ Redirect ke Sign In screen

---

## 📋 CHECKLIST PERBAIKAN

- [ ] Buka Supabase Console
- [ ] Copy-paste RLS_POLICIES.sql
- [ ] Run SQL script
- [ ] Enable RLS di semua tables
- [ ] Test registrasi dengan email baru
- [ ] Verifikasi di Supabase: table users ada data baru
- [ ] Coba login dengan email yang baru didaftar

---

## 🔍 VERIFIKASI DI SUPABASE

Setelah registrasi berhasil:

### 1. Cek Table Users
- SQL Editor → Run query:
```sql
SELECT id, email, full_name, phone_number, birthday 
FROM public.users 
ORDER BY created_at DESC LIMIT 1;
```
Seharusnya muncul row dengan data user yang baru didaftar

### 2. Cek Table User Settings
```sql
SELECT * FROM public.user_settings 
WHERE user_id = (SELECT id FROM public.users ORDER BY created_at DESC LIMIT 1);
```
Seharusnya ada settings dengan nilai default

### 3. Cek Auth Users
- **Authentication** → **Users** di sidebar
- Seharusnya ada user baru dengan email yang didaftar

---

## ⚠️ JIKA MASIH ERROR

Jika masih ada error setelah mengikuti steps di atas:

### Option A: Disable RLS Temporarily (untuk development)
```sql
-- HANYA UNTUK DEVELOPMENT - JANGAN di production!
ALTER TABLE public.users DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_settings DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.cart DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.addresses DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.orders DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.favorites DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.reviews DISABLE ROW LEVEL SECURITY;
```

Kemudian test registrasi lagi. Jika berhasil, berarti problemnya di RLS policy.

### Option B: Check Supabase Logs
- **Logs** di sidebar Supabase Dashboard
- Lihat error details yang lebih lengkap

### Option C: Chat Support Supabase
Jika masih stuck, hubungi support Supabase dengan screenshot error

---

## 📝 PENJELASAN RLS POLICIES

**RLS (Row Level Security)** adalah fitur database untuk membatasi akses data:

- `WITH CHECK (auth.uid() = id)`: 
  - User hanya bisa insert/update row di mana ID mereka cocok dengan auth.uid()
  - Mencegah user memasukkan data user lain

- `USING (auth.uid() = id)`:
  - User hanya bisa read row di mana ID mereka cocok
  - Privasi data terjaga

- `USING (true)` (untuk public tables):
  - Siapa saja bisa baca (restaurants, food items, categories)
  - Tidak perlu authenticated

---

## 🚀 SETELAH REGISTRASI BERHASIL

1. Test Sign In dengan user baru
2. Test forgot password
3. Test update profile
4. Siap untuk implement screens lainnya:
   - Home screen (list restaurants)
   - Restaurant detail (list food)
   - Cart operations
   - Order creation
   - Order tracking
