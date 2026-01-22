-- ============================================
-- INSERT DATA KE SEMUA TABEL DATABASE
-- ============================================

-- 1. INSERT USERS
INSERT INTO users (id, email, full_name, phone_number, profile_image_url, birthday, created_at, updated_at) VALUES
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'budi@example.com', 'Budi Santoso', '081234567890', 'https://via.placeholder.com/150?text=Budi', '1995-05-15', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'siti@example.com', 'Siti Nurhaliza', '081234567891', 'https://via.placeholder.com/150?text=Siti', '1998-03-22', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440003'::uuid, 'rina@example.com', 'Rina Wijaya', '081234567892', 'https://via.placeholder.com/150?text=Rina', '2000-07-10', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440004'::uuid, 'joko@example.com', 'Joko Widodo', '081234567893', 'https://via.placeholder.com/150?text=Joko', '1997-11-01', NOW(), NOW()),
('550e8400-e29b-41d4-a716-446655440005'::uuid, 'dewi@example.com', 'Dewi Lestari', '081234567894', 'https://via.placeholder.com/150?text=Dewi', '1999-09-25', NOW(), NOW());

-- 2. INSERT CATEGORIES
INSERT INTO categories (id, name, icon_name, image_url, display_order, is_active, created_at) VALUES
('660e8400-e29b-41d4-a716-446655440001'::uuid, 'Nasi & Mie', 'rice', 'https://via.placeholder.com/100?text=Nasi', 1, true, NOW()),
('660e8400-e29b-41d4-a716-446655440002'::uuid, 'Burger', 'hamburger', 'https://via.placeholder.com/100?text=Burger', 2, true, NOW()),
('660e8400-e29b-41d4-a716-446655440003'::uuid, 'Pizza', 'pizza', 'https://via.placeholder.com/100?text=Pizza', 3, true, NOW()),
('660e8400-e29b-41d4-a716-446655440004'::uuid, 'Minuman', 'drink', 'https://via.placeholder.com/100?text=Minuman', 4, true, NOW()),
('660e8400-e29b-41d4-a716-446655440005'::uuid, 'Dessert', 'cake', 'https://via.placeholder.com/100?text=Dessert', 5, true, NOW()),
('660e8400-e29b-41d4-a716-446655440006'::uuid, 'Seafood', 'fish', 'https://via.placeholder.com/100?text=Seafood', 6, true, NOW());

-- 3. INSERT RESTAURANTS
INSERT INTO restaurants (id, name, description, image_url, cover_image_url, rating, total_reviews, address, latitude, longitude, phone_number, email, delivery_time_min, delivery_time_max, delivery_fee, minimum_order, is_open, opening_time, closing_time, is_featured, created_at, updated_at) VALUES
('770e8400-e29b-41d4-a716-446655440001'::uuid, 'Mie Akbar Jaya', 'Restoran mie legendaris dengan cita rasa khas', 'https://via.placeholder.com/200?text=Mie+Akbar', 'https://via.placeholder.com/400?text=Mie+Akbar+Cover', 4.7, 125, 'Jl. Gatot Subroto No. 45, Jakarta', -6.2299, 106.8222, '021-1234567', 'info@mieakbar.com', 20, 35, 15000, 50000, true, '08:00', '22:00', true, NOW(), NOW()),
('770e8400-e29b-41d4-a716-446655440002'::uuid, 'Burger King Senayan', 'Restoran burger cepat saji internasional', 'https://via.placeholder.com/200?text=Burger+King', 'https://via.placeholder.com/400?text=Burger+Cover', 4.5, 89, 'Jl. Asia Afrika No. 8, Jakarta', -6.2145, 106.8087, '021-2345678', 'burgerking@example.com', 25, 40, 20000, 60000, true, '09:00', '23:00', true, NOW(), NOW()),
('770e8400-e29b-41d4-a716-446655440003'::uuid, 'Pizza Hut Central', 'Pizza authentik dengan berbagai topping pilihan', 'https://via.placeholder.com/200?text=Pizza+Hut', 'https://via.placeholder.com/400?text=Pizza+Cover', 4.6, 156, 'Jl. Sudirman No. 12, Jakarta', -6.2123, 106.8265, '021-3456789', 'pizzahut@example.com', 30, 45, 18000, 75000, true, '10:00', '23:30', true, NOW(), NOW()),
('770e8400-e29b-41d4-a716-446655440004'::uuid, 'Nasi Goreng Kampung', 'Warung tradisional nasi goreng pedas nikmat', 'https://via.placeholder.com/200?text=Nasi+Goreng', 'https://via.placeholder.com/400?text=Nasi+Cover', 4.4, 78, 'Jl. Kramat Raya No. 28, Jakarta', -6.1900, 106.8050, '021-4567890', 'nasigoreng@example.com', 15, 25, 10000, 30000, true, '07:00', '21:00', false, NOW(), NOW()),
('770e8400-e29b-41d4-a716-446655440005'::uuid, 'Seafood House Premium', 'Restoran seafood mewah dengan pemandangan pantai', 'https://via.placeholder.com/200?text=Seafood', 'https://via.placeholder.com/400?text=Seafood+Cover', 4.8, 234, 'Jl. Pantai Utara No. 99, Jakarta', -6.1234, 106.8876, '021-5678901', 'seafood@example.com', 35, 50, 25000, 150000, true, '11:00', '23:00', true, NOW(), NOW());

-- 4. INSERT FOOD ITEMS
INSERT INTO food_items (id, name, description, price, image_url, rating, reviews, category_id, restaurant_id, is_available, created_at, updated_at) VALUES
-- Dari Mie Akbar Jaya
('880e8400-e29b-41d4-a716-446655440001'::uuid, 'Mie Goreng Spesial', 'Mie goreng dengan telur, bakso, dan sayuran pilihan', 35000, 'https://via.placeholder.com/200?text=Mie+Goreng', 4.7, 45, '660e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440002'::uuid, 'Bakso Kuah Istimewa', 'Bakso lembut dalam kuah kaldu gurih yang menggugah selera', 30000, 'https://via.placeholder.com/200?text=Bakso', 4.6, 32, '660e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440003'::uuid, 'Kwetiau Goreng Seafood', 'Kwetiau dengan udang, cumi, dan daging kepiting', 45000, 'https://via.placeholder.com/200?text=Kwetiau', 4.8, 28, '660e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, true, NOW(), NOW()),

-- Dari Burger King Senayan
('880e8400-e29b-41d4-a716-446655440004'::uuid, 'Whopper Burger', 'Burger ukuran besar dengan daging sapi empuk dan saus spesial', 52000, 'https://via.placeholder.com/200?text=Whopper', 4.5, 56, '660e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440005'::uuid, 'Chicken King Sandwich', 'Sandwich ayam crispy dengan mayo dan lettuce segar', 38000, 'https://via.placeholder.com/200?text=Chicken+Burger', 4.4, 34, '660e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440006'::uuid, 'Double Cheeseburger', 'Burger dengan dua patty dan cheese meleleh', 48000, 'https://via.placeholder.com/200?text=Double+Burger', 4.6, 41, '660e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, true, NOW(), NOW()),

-- Dari Pizza Hut Central
('880e8400-e29b-41d4-a716-446655440007'::uuid, 'Meat Lover Pizza', 'Pizza dengan daging sapi, ham, sosis, dan bacon', 95000, 'https://via.placeholder.com/200?text=Meat+Pizza', 4.7, 67, '660e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440008'::uuid, 'Seafood Deluxe Pizza', 'Pizza dengan udang, cumi, dan daging kepiting segar', 110000, 'https://via.placeholder.com/200?text=Seafood+Pizza', 4.8, 45, '660e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440009'::uuid, 'Margherita Pizza', 'Pizza klasik dengan keju mozarela dan basil segar', 75000, 'https://via.placeholder.com/200?text=Margherita+Pizza', 4.5, 52, '660e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, true, NOW(), NOW()),

-- Dari Nasi Goreng Kampung
('880e8400-e29b-41d4-a716-446655440010'::uuid, 'Nasi Goreng Kampung', 'Nasi goreng pedas dengan telur goreng dan sambal', 25000, 'https://via.placeholder.com/200?text=Nasi+Kampung', 4.4, 38, '660e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440011'::uuid, 'Nasi Kuning Komplit', 'Nasi kuning dengan ayam goreng, tempe, dan tahu', 28000, 'https://via.placeholder.com/200?text=Nasi+Kuning', 4.3, 22, '660e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, true, NOW(), NOW()),

-- Dari Seafood House Premium
('880e8400-e29b-41d4-a716-446655440012'::uuid, 'Udang Butter Garlic', 'Udang segar dengan saus butter garlic yang lezat', 125000, 'https://via.placeholder.com/200?text=Udang+Butter', 4.8, 89, '660e8400-e29b-41d4-a716-446655440006'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440013'::uuid, 'Kepiting Saus Tiram', 'Kepiting besar dengan saus tiram dan sayuran pilihan', 145000, 'https://via.placeholder.com/200?text=Kepiting', 4.8, 76, '660e8400-e29b-41d4-a716-446655440006'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, true, NOW(), NOW()),
('880e8400-e29b-41d4-a716-446655440014'::uuid, 'Fish Steak Premium', 'Fillet ikan premium dengan saus lemon butter', 135000, 'https://via.placeholder.com/200?text=Fish+Steak', 4.7, 56, '660e8400-e29b-41d4-a716-446655440006'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, true, NOW(), NOW());

-- 5. INSERT ADDRESSES
INSERT INTO addresses (id, user_id, name, street, city, province, postal_code, latitude, longitude, is_primary, created_at, updated_at) VALUES
('990e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Rumah', 'Jl. Merdeka No. 123', 'Jakarta', 'DKI Jakarta', '12345', -6.1750, 106.8270, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Kantor', 'Jl. Sudirman No. 45', 'Jakarta', 'DKI Jakarta', '12345', -6.2120, 106.8256, false, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'Rumah', 'Jl. Ahmad Yani No. 56', 'Jakarta', 'DKI Jakarta', '12340', -6.1850, 106.8150, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'Rumah', 'Jl. Hayam Wuruk No. 78', 'Jakarta', 'DKI Jakarta', '12350', -6.1650, 106.8100, true, NOW(), NOW()),
('990e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'Rumah', 'Jl. Gatot Subroto No. 234', 'Jakarta', 'DKI Jakarta', '12355', -6.2300, 106.8200, true, NOW(), NOW());

-- 6. INSERT ORDERS
INSERT INTO orders (id, order_number, user_id, restaurant_id, delivery_address_id, payment_method_id, status, subtotal, delivery_fee, discount_amount, total_amount, payment_status, payment_method, delivery_instructions, estimated_delivery_time, actual_delivery_time, driver_name, driver_phone, driver_rating, created_at, updated_at) VALUES
('aa0e8400-e29b-41d4-a716-446655440001'::uuid, 'ORD-2024-00001', '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, null, 'delivered', 70000, 15000, 0, 85000, 'paid', 'credit_card', 'Tolong dibunyikan bel 3x', '2024-01-15 13:30:00', '2024-01-15 14:05:00', 'Adi Pratama', '081298765432', 4.8, '2024-01-15 13:00:00', '2024-01-15 14:05:00'),
('aa0e8400-e29b-41d4-a716-446655440002'::uuid, 'ORD-2024-00002', '550e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '990e8400-e29b-41d4-a716-446655440003'::uuid, null, 'delivered', 190000, 18000, 0, 208000, 'paid', 'debit_card', 'Jangan lupa saus tambahan', '2024-01-15 19:45:00', '2024-01-15 20:15:00', 'Budi Harjo', '081398765433', 4.9, '2024-01-15 19:15:00', '2024-01-15 20:15:00'),
('aa0e8400-e29b-41d4-a716-446655440003'::uuid, 'ORD-2024-00003', '550e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '990e8400-e29b-41d4-a716-446655440004'::uuid, null, 'on_the_way', 250000, 25000, 15000, 260000, 'paid', 'e_wallet', 'Pesan untuk di bawah pintu saja', '2024-01-21 19:30:00', null, 'Rudi Suranto', '081598765434', 4.7, '2024-01-21 18:45:00', '2024-01-21 18:45:00'),
('aa0e8400-e29b-41d4-a716-446655440004'::uuid, 'ORD-2024-00004', '550e8400-e29b-41d4-a716-446655440004'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, '990e8400-e29b-41d4-a716-446655440005'::uuid, null, 'confirmed', 100000, 20000, 0, 120000, 'paid', 'credit_card', null, '2024-01-21 20:15:00', null, null, null, null, '2024-01-21 19:30:00', '2024-01-21 19:30:00'),
('aa0e8400-e29b-41d4-a716-446655440005'::uuid, 'ORD-2024-00005', '550e8400-e29b-41d4-a716-446655440005'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, null, 'pending', 55000, 10000, 0, 65000, 'pending', null, 'Cepat ya kak, ada acara', '2024-01-21 20:45:00', null, null, null, null, '2024-01-21 20:30:00', '2024-01-21 20:30:00');

-- 7. INSERT ORDER ITEMS
INSERT INTO order_items (id, order_id, food_item_id, quantity, price, special_instructions, created_at) VALUES
('bb0e8400-e29b-41d4-a716-446655440001'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, 2, 35000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440002'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, 1, 45000, 'jangan terlalu pedas', NOW()),
('bb0e8400-e29b-41d4-a716-446655440003'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, 2, 95000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440004'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440009'::uuid, 1, 75000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440005'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, 1, 125000, 'udang jangan setengah matang', NOW()),
('bb0e8400-e29b-41d4-a716-446655440006'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440013'::uuid, 1, 145000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440007'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, 2, 52000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440008'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440005'::uuid, 1, 38000, null, NOW()),
('bb0e8400-e29b-41d4-a716-446655440009'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440010'::uuid, 1, 25000, 'pedas banget', NOW()),
('bb0e8400-e29b-41d4-a716-446655440010'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440011'::uuid, 1, 30000, null, NOW());

-- 8. INSERT CART ITEMS (optional, untuk simulasi cart user)
INSERT INTO cart_items (id, user_id, restaurant_id, food_item_id, quantity, special_instructions, created_at, updated_at) VALUES
('cc0e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440008'::uuid, 1, null, NOW(), NOW()),
('cc0e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440009'::uuid, 2, 'tanpa keju', NOW(), NOW()),
('cc0e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440014'::uuid, 1, 'nasi jangan', NOW(), NOW());

-- 9. INSERT REVIEWS
INSERT INTO reviews (id, food_item_id, user_id, rating, comment, created_at, updated_at) VALUES
('dd0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 5, 'Mie gorengnya enak banget! Porsinya juga besar. Recommended!', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 4, 'Kwetiau seafood lumayan, cuma kurang udang dikit', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 5, 'Pizza meat lover terbaik! Daging banyak dan segar', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 5, 'Udang butter garlic nikmat, fresh, harga sebanding kualitas', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 4, 'Whopper burger biasa saja, tapi tetap enak', NOW(), NOW()),
('dd0e8400-e29b-41d4-a716-446655440006'::uuid, '880e8400-e29b-41d4-a716-446655440010'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 4, 'Nasi goreng kampung rasa autentik, pedas sesuai pesanan', NOW(), NOW());

-- 10. INSERT USER SETTINGS (optional)
INSERT INTO user_settings (id, user_id, language, dark_mode, order_updates_notification, promotions_notification, new_restaurants_notification, app_updates_notification, email_notifications, sms_notifications, biometric_login, currency, created_at, updated_at) VALUES
('ee0e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'id', false, true, true, true, true, true, false, true, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'id', true, true, true, false, true, false, false, false, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'id', false, true, false, true, true, true, true, true, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'id', false, true, true, true, false, false, false, false, 'IDR', NOW(), NOW()),
('ee0e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 'id', true, true, true, true, true, true, false, true, 'IDR', NOW(), NOW());

-- Verifikasi data yang telah diinsert
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_restaurants FROM restaurants;
SELECT COUNT(*) as total_food_items FROM food_items;
SELECT COUNT(*) as total_orders FROM orders;
SELECT COUNT(*) as total_reviews FROM reviews;
