-- ============================================
-- INSERT DATA - HANYA DATA YANG BELUM ADA
-- ============================================

-- 1. INSERT USERS (jika belum ada)
INSERT INTO users (id, email, full_name, phone_number, profile_image_url, birthday, created_at, updated_at) 
VALUES
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'budi@example.com', 'Budi Santoso', '081234567890', 'https://via.placeholder.com/150?text=Budi', '1995-05-15', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'siti@example.com', 'Siti Nurhaliza', '081234567891', 'https://via.placeholder.com/150?text=Siti', '1998-03-22', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440003'::uuid, 'rina@example.com', 'Rina Wijaya', '081234567892', 'https://via.placeholder.com/150?text=Rina', '2000-07-10', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440004'::uuid, 'joko@example.com', 'Joko Widodo', '081234567893', 'https://via.placeholder.com/150?text=Joko', '1997-11-01', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440005'::uuid, 'dewi@example.com', 'Dewi Lestari', '081234567894', 'https://via.placeholder.com/150?text=Dewi', '1999-09-25', NOW(), NOW())
ON CONFLICT DO NOTHING;

-- 2. INSERT ADDRESSES
INSERT INTO addresses (id, user_id, name, street, city, province, postal_code, latitude, longitude, is_primary, created_at, updated_at) 
VALUES
('990e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Rumah', 'Jl. Merdeka No. 123', 'Jakarta', 'DKI Jakarta', '12345', -6.1750, 106.8270, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Kantor', 'Jl. Sudirman No. 45', 'Jakarta', 'DKI Jakarta', '12345', -6.2120, 106.8256, false, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'Rumah', 'Jl. Ahmad Yani No. 56', 'Jakarta', 'DKI Jakarta', '12340', -6.1850, 106.8150, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'Rumah', 'Jl. Hayam Wuruk No. 78', 'Jakarta', 'DKI Jakarta', '12350', -6.1650, 106.8100, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'Rumah', 'Jl. Gatot Subroto No. 234', 'Jakarta', 'DKI Jakarta', '12355', -6.2300, 106.8200, true, NOW(), NOW())
ON CONFLICT DO NOTHING;

-- 3. INSERT ORDERS
INSERT INTO orders (id, order_number, user_id, restaurant_id, delivery_address_id, payment_method_id, status, subtotal, delivery_fee, discount_amount, total_amount, payment_status, payment_method, delivery_instructions, estimated_delivery_time, actual_delivery_time, driver_name, driver_phone, driver_rating, created_at, updated_at) 
VALUES
('aa0e8400-e29b-41d4-a716-446655440001'::uuid, 'ORD-2024-00001', '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, null, 'delivered', 70000, 15000, 0, 85000, 'paid', 'credit_card', 'Tolong dibunyikan bel 3x', '2024-01-15 13:30:00', '2024-01-15 14:05:00', 'Adi Pratama', '081298765432', 4.8, '2024-01-15 13:00:00', '2024-01-15 14:05:00'),
('aa0e8400-e29b-41d4-a716-446655440002'::uuid, 'ORD-2024-00002', '550e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '990e8400-e29b-41d4-a716-446655440003'::uuid, null, 'delivered', 190000, 18000, 0, 208000, 'paid', 'debit_card', 'Jangan lupa saus tambahan', '2024-01-15 19:45:00', '2024-01-15 20:15:00', 'Budi Harjo', '081398765433', 4.9, '2024-01-15 19:15:00', '2024-01-15 20:15:00'),
('aa0e8400-e29b-41d4-a716-446655440003'::uuid, 'ORD-2024-00003', '550e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '990e8400-e29b-41d4-a716-446655440004'::uuid, null, 'on_the_way', 250000, 25000, 15000, 260000, 'paid', 'e_wallet', 'Pesan untuk di bawah pintu saja', '2024-01-21 19:30:00', null, 'Rudi Suranto', '081598765434', 4.7, '2024-01-21 18:45:00', '2024-01-21 18:45:00'),
('aa0e8400-e29b-41d4-a716-446655440004'::uuid, 'ORD-2024-00004', '550e8400-e29b-41d4-a716-446655440004'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, '990e8400-e29b-41d4-a716-446655440005'::uuid, null, 'confirmed', 100000, 20000, 0, 120000, 'paid', 'credit_card', null, '2024-01-21 20:15:00', null, null, null, null, '2024-01-21 19:30:00', '2024-01-21 19:30:00'),
('aa0e8400-e29b-41d4-a716-446655440005'::uuid, 'ORD-2024-00005', '550e8400-e29b-41d4-a716-446655440005'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, null, 'pending', 55000, 10000, 0, 65000, 'pending', null, 'Cepat ya kak, ada acara', '2024-01-21 20:45:00', null, null, null, null, '2024-01-21 20:30:00', '2024-01-21 20:30:00')
ON CONFLICT DO NOTHING;

-- 4. INSERT ORDER ITEMS
INSERT INTO order_items (id, order_id, food_item_id, quantity, price, special_instructions, created_at) 
VALUES
('bb0e8400-e29b-41d4-a716-446655440001'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, 2, 35000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440002'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, 1, 45000, 'jangan terlalu pedas', NOW()),
('bb0e8400-e29b-41d4-a716-446655440003'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, 2, 95000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440004'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440009'::uuid, 1, 75000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440005'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, 1, 125000, 'udang jangan setengah matang', NOW()),
('bb0e8400-e29b-41d4-a716-446655440006'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440013'::uuid, 1, 145000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440007'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, 2, 52000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440008'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440005'::uuid, 1, 38000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440009'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440010'::uuid, 1, 25000, 'pedas banget', NOW()),
('bb0e8400-e29b-41d4-a716-446655440010'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440011'::uuid, 1, 30000, null, NOW())
ON CONFLICT DO NOTHING;

-- 5. INSERT REVIEWS
INSERT INTO reviews (id, food_item_id, user_id, rating, comment, created_at, updated_at) 
VALUES
('dd0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 5, 'Mie gorengnya enak banget! Porsinya juga besar. Recommended!', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 4, 'Kwetiau seafood lumayan, cuma kurang udang dikit', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 5, 'Pizza meat lover terbaik! Daging banyak dan segar', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 5, 'Udang butter garlic nikmat, fresh, harga sebanding kualitas', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 4, 'Whopper burger biasa saja, tapi tetap enak', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440006'::uuid, '880e8400-e29b-41d4-a716-446655440010'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 4, 'Nasi goreng kampung rasa autentik, pedas sesuai pesanan', NOW(), NOW())
ON CONFLICT DO NOTHING;

-- 6. INSERT USER SETTINGS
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
SELECT 'Addresses', COUNT(*) FROM addresses
UNION ALL
SELECT 'Orders', COUNT(*) FROM orders
UNION ALL
SELECT 'Order Items', COUNT(*) FROM order_items
UNION ALL
SELECT 'Reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'User Settings', COUNT(*) FROM user_settings;
