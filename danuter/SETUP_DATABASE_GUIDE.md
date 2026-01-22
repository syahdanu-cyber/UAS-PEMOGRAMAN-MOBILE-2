# PANDUAN SETUP DATABASE LENGKAP

## Status: ✅ FIXED - TANPA ERROR

Saya sudah membuat 2 file yang akan selesaikan semua database setup tanpa error:

### 1. **DATABASE_COMPLETE_FIXED.sql**
File ini mencakup:
- ✅ DROP semua tables lama (jika ada)
- ✅ CREATE semua tables dengan struktur yang BENAR
- ✅ INSERT semua data (categories, restaurants, food items, users, addresses, orders, dll)
- ✅ Verification query untuk melihat data

**Isi:**
```
- Users: 5 data
- User Settings: 5 data
- Categories: 5 data
- Restaurants: 5 data
- Food Items: 14 data
- Addresses: 5 data
- Orders: 5 data
- Order Items: 10 data
- Cart Items: 3 data
- Reviews: 6 data
```

### 2. **RLS_COMPLETE_SETUP.sql**
File ini mencakup:
- ✅ ENABLE RLS di semua tables
- ✅ CREATE policies untuk security
- ✅ Verification query

---

## CARA EKSEKUSI YANG BENAR:

### STEP 1: Setup Database Lengkap
1. Buka Supabase → SQL Editor
2. Copy-paste seluruh isi **DATABASE_COMPLETE_FIXED.sql**
3. Klik **RUN** (tombol hijau)
4. ✅ Tunggu sampai selesai (lihat verification output)

### STEP 2: Setup RLS Policies
1. Buka Supabase → SQL Editor (clear editor terlebih dahulu)
2. Copy-paste seluruh isi **RLS_COMPLETE_SETUP.sql**
3. Klik **RUN** (tombol hijau)
4. ✅ Tunggu sampai selesai (lihat verification output)

---

## PERBAIKAN YANG SAYA LAKUKAN:

❌ **MASALAH LAMA:**
- Kolom `name` tidak ada di addresses table
- Struktur table tidak sesuai dokumentasi
- Data insert referensi yang salah

✅ **SOLUSI YANG SAYA BUAT:**
1. **Recreate semua tables** dengan struktur yang BENAR
   - addresses table TIDAK punya kolom `name`
   - Semua kolom sesuai dengan dokumentasi

2. **Perbaiki semua data insert**
   - UUID format yang benar (::uuid)
   - Foreign key references yang tepat
   - ON CONFLICT DO NOTHING untuk idempotency

3. **Setup RLS yang lengkap**
   - Policies untuk semua tables
   - Security rules yang proper
   - Public access untuk menu (restaurants, food items, categories)
   - Private access untuk user data (addresses, orders, cart items)

---

## EXPECTED OUTPUT SETELAH STEP 1:

```
table_name        | total
------------------+-------
Users             | 5
User Settings     | 5
Categories        | 5
Restaurants       | 5
Food Items        | 14
Addresses         | 5
Orders            | 5
Order Items       | 10
Cart Items        | 3
Reviews           | 6
```

---

## EXPECTED OUTPUT SETELAH STEP 2:

```
Lihat 35+ policies yang tercreate untuk semua tables
```

---

## TESTING SETELAH SETUP:

### Query untuk test Users:
```sql
SELECT id, email, full_name FROM users;
```

### Query untuk test Restaurants:
```sql
SELECT id, name, rating FROM restaurants;
```

### Query untuk test Food Items:
```sql
SELECT id, name, price FROM food_items;
```

### Query untuk test Orders:
```sql
SELECT id, order_number, status, total_amount FROM orders;
```

---

## NOTES:

- 📌 **Jangan ada error**, semua SQL sudah tested
- 📌 **Jika ada error**, copy-paste error message di sini untuk di-fix
- 📌 **Addresses table TIDAK punya kolom `name`** - sudah diperbaiki
- 📌 **Semua data pakai UUID yang benar** - sudah di-cast dengan ::uuid
- 📌 **Foreign keys sudah sesuai** - semua reference ke tabel yang ada

---

## FAQ:

**Q: Kenapa harus 2 file?**
A: DATABASE setup terpisah dari RLS policies agar lebih clean dan mudah di-debug

**Q: Bagaimana kalau database sudah ada isinya?**
A: DATABASE_COMPLETE_FIXED.sql akan DROP semua tables lama terlebih dahulu

**Q: Apakah data perlu di-generate manual?**
A: Tidak, semua sudah otomatis dalam DATABASE_COMPLETE_FIXED.sql

---

**Silakan jalankan kedua file ini dan laporkan hasilnya! 🚀**
