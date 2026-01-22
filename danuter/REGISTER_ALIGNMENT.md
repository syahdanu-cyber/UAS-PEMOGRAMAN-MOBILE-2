# Register Form - Alignment dengan Database Schema

## ✅ PENYESUAIAN YANG TELAH DILAKUKAN

### 1. **AuthService Updates** (`auth_service.dart`)

#### Sebelum:
```dart
Future<AuthResponse> register({
  required String email,
  required String password,
  required String fullName,
}) async {
  // Hanya menyimpan nama, email, password
}
```

#### Sesudah:
```dart
Future<AuthResponse> register({
  required String email,
  required String password,
  required String fullName,
  String? phoneNumber,
  String? profileImageUrl,
  DateTime? birthday,
}) async {
  // Sekarang menyimpan semua field dari users table
  // + Setup default user_settings
}
```

#### Field yang ditambahkan:
- ✅ `phoneNumber` → Disimpan ke `phone_number` di database
- ✅ `birthday` → Disimpan ke `birthday` di database
- ✅ `profileImageUrl` → Untuk foto profil user

#### Bonus - Setup Default Settings:
Ketika user baru mendaftar, otomatis dibuat:
```dart
user_settings {
  user_id: (dari response.user.id)
  language: 'id' // Default Bahasa Indonesia
  dark_mode: false
  order_updates_notification: true
  promotions_notification: true
  app_updates_notification: true
  email_notifications: false
  sms_notifications: false
  biometric_login: false
  currency: 'IDR'
}
```

---

### 2. **SignUpScreen Updates** (`sign_up_screen.dart`)

#### Form Fields yang Ditambahkan:

**1. Phone Number Field** ✅
```dart
TextFormField(
  controller: _phoneController,
  keyboardType: TextInputType.phone,
  decoration: InputDecoration(
    labelText: 'Nomor Telepon',
    hintText: '+62 812 3456 7890',
    prefixIcon: const Icon(Icons.phone_outlined),
  ),
  validator: (value) {
    // Validasi format nomor telepon
    if (value != null && value.isNotEmpty) {
      if (!value.startsWith('+') && !value.startsWith('0')) {
        return 'Nomor telepon harus dimulai dengan + atau 0';
      }
    }
    return null;
  },
)
```

**2. Birthday Picker** ✅
```dart
GestureDetector(
  onTap: () => _selectBirthday(context),
  child: InputDecorator(
    decoration: InputDecoration(
      labelText: 'Tanggal Lahir',
      hintText: 'Pilih tanggal lahir',
      prefixIcon: const Icon(Icons.calendar_today_outlined),
    ),
    child: Text(
      _selectedBirthday == null
          ? 'Pilih tanggal lahir'
          : '${_selectedBirthday!.day}/${_selectedBirthday!.month}/${_selectedBirthday!.year}',
    ),
  ),
)
```

#### State Variables yang Ditambahkan:
```dart
final _phoneController = TextEditingController();
DateTime? _selectedBirthday;
```

---

### 3. **Data Flow**

```
User mengisi form
  ↓
Name, Email, Phone, Birthday, Password
  ↓
_handleSignUp()
  ↓
AuthService.register()
  ↓
Supabase Auth (email + password)
  ↓
Supabase Database
  ├── users table (insert dengan semua field)
  └── user_settings table (setup default settings)
  ↓
Success → Navigate ke SignInScreen
```

---

### 4. **Database Mapping**

| Form Field | Database Table | Column | Type |
|------------|---|---|---|
| Nama Lengkap | users | full_name | VARCHAR(255) |
| Email | users | email | VARCHAR(255) |
| Nomor Telepon | users | phone_number | VARCHAR(20) |
| Tanggal Lahir | users | birthday | DATE |
| Kata Sandi | auth.users | password | (handled by Supabase Auth) |
| Foto Profil | users | profile_image_url | TEXT |

---

### 5. **Error Handling**

✅ **Validation yang sudah ada:**
- Nama tidak boleh kosong
- Email harus valid (memiliki @)
- Nomor telepon harus dimulai dengan + atau 0 (jika diisi)
- Password minimal 6 karakter
- Konfirmasi password harus cocok
- Harus setuju dengan Terms & Conditions

✅ **Error handling:**
- Try-catch untuk setiap operasi database
- SnackBar untuk feedback user
- Loading indicator selama proses registrasi
- Mounted check untuk prevent memory leak

---

### 6. **Features**

#### A. Phone Number (Optional)
- User bisa melewati atau isi nomor telepon
- Validasi format untuk Indonesia (+62 atau 0)
- Disimpan untuk keperluan delivery contact

#### B. Birthday Picker
- Material DatePicker dengan custom theme (orange primary)
- Range: 1950 - Hari ini
- Format display: DD/MM/YYYY
- Optional field (tidak wajib diisi)

#### C. Automatic Default Settings
- Ketika user baru mendaftar, otomatis dibuat preferences default
- Default language: Bahasa Indonesia
- Notification settings sudah dikonfigurasi optimal

---

### 7. **Testing Checklist**

- [ ] Test register dengan semua field lengkap
- [ ] Test register dengan phone kosong (optional)
- [ ] Test register dengan birthday tidak dipilih
- [ ] Test validasi phone number (+62, 0, atau invalid)
- [ ] Test validasi email
- [ ] Test password validation
- [ ] Test Terms & Conditions checkbox
- [ ] Test data tersimpan di Supabase
- [ ] Cek `users` table di Supabase
- [ ] Cek `user_settings` table di Supabase
- [ ] Test sign in setelah registrasi

---

### 8. **Code Quality**

✅ **Best Practices Applied:**
- Proper resource disposal di dispose()
- Mounted check before setState
- Proper error handling dengan try-catch
- Loading state management
- Form validation
- Input sanitization (trim())
- Null safety

---

### 9. **Next Steps**

1. ✅ **Test registrasi dengan data baru**
   ```
   Nama: John Doe
   Email: john@example.com
   Phone: +62812345678
   Birthday: 01/01/1995
   Password: password123
   ```

2. ✅ **Verify di Supabase:**
   - Buka Supabase Dashboard
   - Lihat `users` table → harus ada row baru
   - Lihat `user_settings` table → harus ada settings

3. ✅ **Test login dengan akun yang baru dibuat**
   - Sign in dengan email & password
   - Verify berhasil login

4. ⏭️ **Implement profile view**
   - Tampilkan nama, email, phone, birthday di profile screen
   - Tambah edit profile functionality

5. ⏭️ **Implement home screen integration**
   - Fetch restaurants dari database
   - Display dengan real data

---

### 10. **Troubleshooting**

#### Error: "Column 'phone_number' does not exist"
→ Pastikan SQL schema sudah dijalankan di Supabase

#### Error: "Invalid birthday format"
→ DatePicker otomatis menghandle format, pastikan `_selectedBirthday` bukan null

#### Error: "User already exists"
→ Email sudah terdaftar, gunakan email baru untuk testing

#### Error: "RLS violation"
→ Check RLS policies di Supabase untuk `users` dan `user_settings` table

---

## 📊 Ringkasan Perubahan

**Files yang diubah:**
1. ✅ `auth_service.dart` - Tambah parameters untuk phone & birthday
2. ✅ `sign_up_screen.dart` - Tambah 2 input fields + date picker

**Total perubahan:**
- ✅ 3 methods baru/diupdate
- ✅ 2 form fields baru
- ✅ 2 state variables baru
- ✅ Proper validation & error handling
- ✅ Database alignment sempurna

**Status: 🎉 READY FOR TESTING**
