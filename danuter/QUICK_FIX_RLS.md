# RINGKAS: FIX RLS ERROR

## Masalah
User tidak bisa register karena RLS policy tidak mengizinkan insert ke table 'users'.

## Solusi Cepat (5 Menit)

### 1. Buka Supabase Dashboard
https://app.supabase.com → pilih project

### 2. SQL Editor
Paste script ini dan RUN:

```sql
-- Users
DROP POLICY IF EXISTS "Users can insert their own data" ON public.users;
DROP POLICY IF EXISTS "Users can read their own data" ON public.users;
DROP POLICY IF EXISTS "Users can update their own data" ON public.users;

CREATE POLICY "Users can insert their own data" ON public.users FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "Users can read their own data" ON public.users FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update their own data" ON public.users FOR UPDATE USING (auth.uid() = id) WITH CHECK (auth.uid() = id);

-- User Settings
DROP POLICY IF EXISTS "Users can insert their own settings" ON public.user_settings;
DROP POLICY IF EXISTS "Users can read their own settings" ON public.user_settings;
DROP POLICY IF EXISTS "Users can update their own settings" ON public.user_settings;

CREATE POLICY "Users can insert their own settings" ON public.user_settings FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can read their own settings" ON public.user_settings FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can update their own settings" ON public.user_settings FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- Public Read
DROP POLICY IF EXISTS "Anyone can read restaurants" ON public.restaurants;
DROP POLICY IF EXISTS "Anyone can read food items" ON public.food_items;
DROP POLICY IF EXISTS "Anyone can read categories" ON public.categories;

CREATE POLICY "Anyone can read restaurants" ON public.restaurants FOR SELECT USING (true);
CREATE POLICY "Anyone can read food items" ON public.food_items FOR SELECT USING (true);
CREATE POLICY "Anyone can read categories" ON public.categories FOR SELECT USING (true);
```

### 3. Enable RLS di Tables
Table Editor → Pilih masing-masing table → Settings → Enable RLS

Tables:
- users ✓
- user_settings ✓
- restaurants ✓
- food_items ✓
- categories ✓
- cart ✓
- orders ✓
- addresses ✓
- favorites ✓
- reviews ✓

### 4. Test Register Lagi
Refresh http://localhost:64452, coba daftar dengan email baru.

---

## Jika Masih Error

Matikan RLS temp untuk development:

```sql
ALTER TABLE public.users DISABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_settings DISABLE ROW LEVEL SECURITY;
```

Kemudian test lagi. Jika berhasil, problemnya RLS policy, bukan code.
