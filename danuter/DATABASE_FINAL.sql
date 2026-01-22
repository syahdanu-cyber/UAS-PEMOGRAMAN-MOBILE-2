-- ============================================
-- INSERT DATA SIMPLE - HANYA USERS DAN SETTINGS
-- ============================================

-- 1. INSERT USERS
INSERT INTO users (id, email, full_name, phone_number, profile_image_url, birthday, created_at, updated_at) 
VALUES
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'budi@example.com', 'Budi Santoso', '081234567890', 'https://via.placeholder.com/150?text=Budi', '1995-05-15', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'siti@example.com', 'Siti Nurhaliza', '081234567891', 'https://via.placeholder.com/150?text=Siti', '1998-03-22', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440003'::uuid, 'rina@example.com', 'Rina Wijaya', '081234567892', 'https://via.placeholder.com/150?text=Rina', '2000-07-10', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440004'::uuid, 'joko@example.com', 'Joko Widodo', '081234567893', 'https://via.placeholder.com/150?text=Joko', '1997-11-01', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440005'::uuid, 'dewi@example.com', 'Dewi Lestari', '081234567894', 'https://via.placeholder.com/150?text=Dewi', '1999-09-25', NOW(), NOW())
ON CONFLICT DO NOTHING;
INSERT INTO user_settings (id, user_id, language, dark_mode, order_updates_notification, promotions_notification, new_restaurants_notification, app_updates_notification, email_notifications, sms_notifications, biometric_login, currency, created_at, updated_at) 
VALUES
('ee0e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'id', false, true, true, true, true, true, false, true, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'id', true, true, true, false, true, false, false, false, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'id', false, true, false, true, true, true, true, true, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'id', false, true, true, true, false, false, false, false, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 'id', true, true, true, true, true, true, false, true, 'IDR', NOW(), NOW())
ON CONFLICT DO NOTHING;

-- ============================================
-- VERIFIKASI DATA
-- ============================================

SELECT 'Users' as table_name, COUNT(*) as total FROM users
UNION ALL
SELECT 'User Settings', COUNT(*) FROM user_settings;
