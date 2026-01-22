# Perbaiki RLS Policy di Supabase Console

## Langkah-langkah Perbaikan:

### 1. Buka Supabase Dashboard
- Buka browser ke: https://app.supabase.com
- Login dengan akun Anda
- Pilih project "Food Delivery App"

### 2. Hapus RLS Policy yang Ada (jika ada)
- Klik menu **SQL Editor** (atau **Authentication** → **Policies**)
- Cari table **users**
- Delete semua policies yang ada untuk table ini

### 3. Buat Policy Baru untuk CREATE (Insert)

Jalankan SQL berikut di **SQL Editor**:

```sql
-- Allow authenticated users to insert their own data
CREATE POLICY "Users can insert their own data"
  ON public.users
  FOR INSERT
  WITH CHECK (auth.uid() = id);

-- Allow authenticated users to read their own data
CREATE POLICY "Users can read their own data"
  ON public.users
  FOR SELECT
  USING (auth.uid() = id);

-- Allow authenticated users to update their own data
CREATE POLICY "Users can update their own data"
  ON public.users
  FOR UPDATE
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Allow public read access untuk data restaurant/food (optional)
CREATE POLICY "Anyone can read restaurants"
  ON public.restaurants
  FOR SELECT
  USING (true);

CREATE POLICY "Anyone can read food items"
  ON public.food_items
  FOR SELECT
  USING (true);

CREATE POLICY "Anyone can read categories"
  ON public.categories
  FOR SELECT
  USING (true);
```

### 4. Enable RLS di Table yang Perlu
- Untuk setiap table, pastikan RLS **ENABLED**
- Klik table → Settings → Enable RLS

### 5. Test Registrasi Lagi
- Refresh browser (Ctrl+F5)
- Coba daftar dengan data baru
- Seharusnya berhasil sekarang!

## Alternatif: Jika Masih Ada Error

Jika masih error, Anda bisa temporarily **disable RLS** untuk development:

```sql
-- Disable RLS untuk users table (hanya untuk development!)
ALTER TABLE public.users DISABLE ROW LEVEL SECURITY;

-- Disable RLS untuk user_settings
ALTER TABLE public.user_settings DISABLE ROW LEVEL SECURITY;

-- ... etc untuk table lain
```

Kemudian setelah registrasi berfungsi, enable kembali dan buat policy yang tepat.

## Penjelasan Teknis

- **RLS (Row Level Security)**: Fitur keamanan database yang membatasi akses data berdasarkan policies
- **auth.uid()**: Fungsi Supabase yang mengembalikan ID user yang currently authenticated
- **WITH CHECK**: Kondisi yang harus dipenuhi untuk operasi DML (INSERT, UPDATE)
- **USING**: Kondisi yang harus dipenuhi untuk operasi SELECT/DELETE

Error terjadi karena policy menghalangi user baru untuk insert data mereka sendiri.
