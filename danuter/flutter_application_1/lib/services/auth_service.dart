import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabaseClient = Supabase.instance.client;

  // Register dengan email dan password
  Future<AuthResponse> register({
    required String email,
    required String password,
    required String fullName,
    String? phoneNumber,
    String? profileImageUrl,
    DateTime? birthday,
  }) async {
    try {
      // Bersihkan email - trim, lowercase, dan validasi format
      final cleanEmail = email.trim().toLowerCase();
      
      // Validasi email format sederhana
      if (!_isValidEmail(cleanEmail)) {
        throw Exception('Format email tidak valid: $cleanEmail');
      }
      
      // Daftar user ke Supabase Auth
      final response = await _supabaseClient.auth.signUp(
        email: cleanEmail,
        password: password,
      );

      // Jika berhasil, simpan data user tambahan ke database
      if (response.user != null) {
        await _supabaseClient.from('users').insert({
          'id': response.user!.id,
          'email': cleanEmail,
          'full_name': fullName,
          'phone_number': phoneNumber,
          'profile_image_url': profileImageUrl,
          'birthday': birthday?.toIso8601String(),
          'created_at': DateTime.now().toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        });

        // Setup default user settings
        await _supabaseClient.from('user_settings').insert({
          'user_id': response.user!.id,
          'language': 'id', // Default ke Bahasa Indonesia
          'dark_mode': false,
          'order_updates_notification': true,
          'promotions_notification': true,
          'new_restaurants_notification': false,
          'app_updates_notification': true,
          'email_notifications': false,
          'sms_notifications': false,
          'biometric_login': false,
          'currency': 'IDR',
        });
      }

      return response;
    } catch (e) {
      throw Exception('Gagal mendaftar: $e');
    }
  }

  // Sign in with email and password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    try {
      // Bersihkan email
      final cleanEmail = email.trim().toLowerCase();
      
      return await _supabaseClient.auth.signInWithPassword(
        email: cleanEmail,
        password: password,
      );
    } catch (e) {
      throw Exception('Gagal masuk: $e');
    }
  }

  // Keluar
  Future<void> signOut() async {
    try {
      await _supabaseClient.auth.signOut();
    } catch (e) {
      throw Exception('Gagal keluar: $e');
    }
  }

  // Dapatkan user saat ini
  User? getCurrentUser() {
    return _supabaseClient.auth.currentUser;
  }

  // Cek apakah user sudah login
  bool isUserLoggedIn() {
    return _supabaseClient.auth.currentUser != null;
  }

  // Reset password
  Future<void> resetPassword({required String email}) async {
    try {
      final cleanEmail = email.trim().toLowerCase();
      await _supabaseClient.auth.resetPasswordForEmail(cleanEmail);
    } catch (e) {
      throw Exception('Gagal mengirim reset password: $e');
    }
  }

  // Perbarui password
  Future<void> updatePassword({required String newPassword}) async {
    try {
      await _supabaseClient.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } catch (e) {
      throw Exception('Gagal memperbarui password: $e');
    }
  }

  // Get user profile from database
  Future<Map<String, dynamic>?> getUserProfile({required String userId}) async {
    try {
      final response = await _supabaseClient
          .from('users')
          .select()
          .eq('id', userId)
          .single();
      return response;
    } catch (e) {
      throw Exception('Gagal mengambil profil pengguna: $e');
    }
  }

  // Perbarui profil user
  Future<void> updateUserProfile({
    required String userId,
    required Map<String, dynamic> data,
  }) async {
    try {
      await _supabaseClient.from('users').update(data).eq('id', userId);
    } catch (e) {
      throw Exception('Gagal memperbarui profil: $e');
    }
  }

  // Helper function untuk validasi email
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }
}
