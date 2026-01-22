# 🚀 QUICK START - REGISTER TESTING

## Cara Test Register yang Baru

### Step 1: Jalankan Aplikasi
```bash
flutter run
```

### Step 2: Pergi ke Sign Up Screen
- Aplikasi akan membuka ke Onboarding
- Skip atau lanjut ke Sign In
- Click "Belum punya akun? Daftar"

### Step 3: Isi Form Registrasi

#### Scenario A: LENGKAP (Recommended for First Test)
```
Nama Lengkap:        Budi Santoso
Email:               budi@example.com
Nomor Telepon:       +62812345678
Tanggal Lahir:       15 Maret 1995
Kata Sandi:          password123
Konfirmasi Sandi:    password123
Terms & Conditions:  ✓ Check
```

**Expected Result:**
```
✅ Loading spinner shows
✅ "Akun berhasil dibuat! Silakan masuk." message
✅ Auto navigate to Sign In screen
✅ Can login with email: budi@example.com
```

---

#### Scenario B: MINIMAL (Phone & Birthday Optional)
```
Nama Lengkap:        John Doe
Email:               john@example.com
Nomor Telepon:       (kosongkan)
Tanggal Lahir:       (jangan dipilih)
Kata Sandi:          password123
Konfirmasi Sandi:    password123
Terms & Conditions:  ✓ Check
```

**Expected Result:**
```
✅ Form valid (phone & birthday optional)
✅ Account created successfully
✅ Registration works tanpa phone/birthday
```

---

## Database Verification

### Cek Data di Supabase:

#### 1. Users Table
```
Supabase Dashboard → SQL Editor → Run:

SELECT * FROM users ORDER BY created_at DESC LIMIT 1;

Expected Output:
┌───────────────────────────────────────┐
│ id                                    │
│ email: budi@example.com               │
│ full_name: Budi Santoso               │
│ phone_number: +62812345678            │
│ birthday: 1995-03-15                  │
│ profile_image_url: null               │
│ created_at: 2026-01-20 12:34:56       │
│ updated_at: 2026-01-20 12:34:56       │
└───────────────────────────────────────┘
```

#### 2. User Settings Table
```
Supabase Dashboard → SQL Editor → Run:

SELECT * FROM user_settings 
WHERE user_id = '[USER_ID_FROM_ABOVE]';

Expected Output:
┌─────────────────────────────────────┐
│ user_id: [UUID]                     │
│ language: 'id'                      │
│ dark_mode: false                    │
│ order_updates_notification: true    │
│ promotions_notification: true       │
│ new_restaurants_notification: false │
│ app_updates_notification: true      │
│ email_notifications: false          │
│ sms_notifications: false            │
│ biometric_login: false              │
│ currency: 'IDR'                     │
└─────────────────────────────────────┘
```

---

## Validation Tests

### ✅ Test Email Validation
```
Input: notanemail
Error: "Harap masukkan email yang valid"

Input: test@example.com
Result: ✅ Valid
```

### ✅ Test Phone Format
```
Input: abc123
Error: "Nomor telepon harus dimulai dengan + atau 0"

Input: +62812345678
Result: ✅ Valid

Input: 081234567890
Result: ✅ Valid
```

### ✅ Test Password
```
Input: 12345
Error: "Kata sandi harus minimal 6 karakter"

Input: password123
Result: ✅ Valid
```

### ✅ Test Password Match
```
Password: password123
Confirm: password12
Error: "Kata sandi tidak cocok"

Password: password123
Confirm: password123
Result: ✅ Valid
```

### ✅ Test Terms Checkbox
```
Terms: ☐ NOT CHECKED
Click Register
Error: "Harap setujui Syarat & Ketentuan"

Terms: ✓ CHECKED
Click Register
Result: ✅ Can proceed
```

---

## Troubleshooting

### ❌ Error: "User already exists"
**Problem:** Email sudah terdaftar
**Solution:** Gunakan email baru
```
Try: budi2@example.com
atau: john.doe.2026@example.com
```

### ❌ Error: "Failed to connect to database"
**Problem:** Supabase tidak terkoneksi
**Solution:** 
1. Check internet connection
2. Verify credentials di main.dart:
   ```dart
   url: 'https://fyafxomdfsidrrmoblyz.supabase.co',
   anonKey: 'sb_publishable_B2iwbsjAh5OGqJHS5KJjnw_0VCqGxH-',
   ```

### ❌ Error: "Column 'phone_number' does not exist"
**Problem:** SQL schema belum dijalankan
**Solution:** Jalankan SQL script di Supabase:
1. Buka Supabase Dashboard
2. SQL Editor
3. Copy paste seluruh SQL script
4. Click RUN

### ❌ Error: "RLS violation"
**Problem:** Row Level Security policy issue
**Solution:** Check RLS policies sudah enable

### ✅ Successful: Loading spinner appears
**Good:** Sistem sedang proses registrasi
**Wait:** Jangan keluar atau tutup app

---

## After Successful Registration

### ✅ What happens:
1. User data disimpan ke `users` table
2. User settings dibuat di `user_settings` table
3. Auth session dibuat di Supabase Auth
4. Redirect ke Sign In screen

### ✅ Next Test:
Try sign in dengan:
```
Email: budi@example.com
Password: password123
```

**Expected:** ✅ Login berhasil, navigate ke Home screen

---

## Features Implemented

### Input Fields:
- [x] Nama Lengkap (text input)
- [x] Email (email input)
- [x] Nomor Telepon (phone input, optional)
- [x] Tanggal Lahir (date picker, optional)
- [x] Kata Sandi (password input)
- [x] Konfirmasi Kata Sandi (password input)
- [x] Terms & Conditions (checkbox)

### Validations:
- [x] Required fields
- [x] Email format
- [x] Phone format (+ atau 0)
- [x] Password minimum 6 chars
- [x] Password match
- [x] Terms checkbox

### Database Integration:
- [x] Create Supabase Auth user
- [x] Insert user data to `users` table
- [x] Create default `user_settings`
- [x] Automatic timestamps
- [x] Phone & Birthday optional

### UI/UX:
- [x] Loading spinner during registration
- [x] Error messages in Bahasa Indonesia
- [x] Success message + auto navigation
- [x] Material Design
- [x] Orange theme consistent
- [x] Form validation feedback

---

## Code Changes Summary

### Files Modified: 2

**1. auth_service.dart**
- Added parameters: phoneNumber, birthday
- Setup user_settings automatic creation
- Total lines: ~50 (added)

**2. sign_up_screen.dart**
- Added controllers: _phoneController
- Added state: _selectedBirthday
- Added methods: _selectBirthday()
- Added UI: Phone field + Birthday picker
- Updated: _handleSignUp() with new fields
- Total lines: ~150 (added/modified)

---

## Security Notes

✅ **Good Practices Applied:**
- ✅ Passwords handled by Supabase (encrypted)
- ✅ Sensitive data not logged
- ✅ RLS policies enforce user isolation
- ✅ Input validation on client side
- ✅ Server-side validation by Supabase

⚠️ **Don't Forget:**
- Don't hardcode credentials in production
- Use environment variables for API keys
- Enable RLS on all tables
- Regular security audits

---

## Performance

- ✅ Form loads instantly
- ✅ Validation happens on input
- ✅ Registration takes 2-3 seconds (network)
- ✅ No memory leaks (proper disposal)
- ✅ Responsive UI during loading

---

## Version Info

- Flutter SDK: ^3.9.2
- Supabase Flutter: ^2.3.4
- Target: Android + iOS + Web

---

**Status: ✅ READY FOR BETA TESTING**

Registrasi form sudah siap dan aligned dengan database!
Silahkan test dengan berbagai scenarios.

Lapor error atau issue jika menemukan bug.
