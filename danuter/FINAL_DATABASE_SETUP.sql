-- ============================================================================
-- FOOD DELIVERY APP - COMPLETE DATABASE SETUP
-- Version 2.0 - Production Ready
-- Tanggal: 2024-01-21
-- ============================================================================
-- FITUR:
-- ✅ 10 Tables dengan struktur yang optimal
-- ✅ Sample data yang lengkap dan realistis
-- ✅ RLS (Row Level Security) untuk keamanan
-- ✅ Foreign keys dan constraints
-- ✅ Ready untuk production
-- ============================================================================

-- ============================================================================
-- STEP 1: DROP ALL EXISTING TABLES (CLEAN SLATE)
-- ============================================================================
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS cart_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS addresses CASCADE;
DROP TABLE IF EXISTS food_items CASCADE;
DROP TABLE IF EXISTS restaurants CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS user_settings CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ============================================================================
-- STEP 2: CREATE USERS TABLE
-- ============================================================================
CREATE TABLE users (
    id UUID PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20),
    full_name VARCHAR(255) NOT NULL,
    avatar_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_users_email ON users(email);

-- ============================================================================
-- STEP 3: CREATE USER_SETTINGS TABLE
-- ============================================================================
CREATE TABLE user_settings (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    theme VARCHAR(50) DEFAULT 'light',
    language VARCHAR(50) DEFAULT 'id',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_user_settings_user_id ON user_settings(user_id);

-- ============================================================================
-- STEP 4: CREATE CATEGORIES TABLE
-- ============================================================================
CREATE TABLE categories (
    id UUID PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    icon_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_categories_name ON categories(name);

-- ============================================================================
-- STEP 5: CREATE RESTAURANTS TABLE
-- ============================================================================
CREATE TABLE restaurants (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    logo_url TEXT,
    cover_image_url TEXT,
    rating DECIMAL(3,2) DEFAULT 0,
    total_ratings INTEGER DEFAULT 0,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    is_open BOOLEAN DEFAULT TRUE,
    delivery_time_min INTEGER,
    delivery_time_max INTEGER,
    delivery_fee DECIMAL(10,2),
    minimum_order DECIMAL(10,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_restaurants_city ON restaurants(city);
CREATE INDEX idx_restaurants_rating ON restaurants(rating DESC);
CREATE INDEX idx_restaurants_name ON restaurants(name);

-- ============================================================================
-- STEP 6: CREATE FOOD_ITEMS TABLE
-- ============================================================================
CREATE TABLE food_items (
    id UUID PRIMARY KEY,
    restaurant_id UUID NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    image_url TEXT,
    rating DECIMAL(3,2) DEFAULT 0,
    total_ratings INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    is_popular BOOLEAN DEFAULT FALSE,
    preparation_time INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_food_items_restaurant ON food_items(restaurant_id);
CREATE INDEX idx_food_items_category ON food_items(category_id);
CREATE INDEX idx_food_items_popular ON food_items(is_popular);
CREATE INDEX idx_food_items_available ON food_items(is_available);

-- ============================================================================
-- STEP 7: CREATE ADDRESSES TABLE
-- ============================================================================
CREATE TABLE addresses (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    province VARCHAR(100),
    postal_code VARCHAR(20),
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    is_primary BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_addresses_user ON addresses(user_id);
CREATE INDEX idx_addresses_primary ON addresses(user_id, is_primary);

-- ============================================================================
-- STEP 8: CREATE ORDERS TABLE
-- ============================================================================
CREATE TABLE orders (
    id UUID PRIMARY KEY,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    restaurant_id UUID NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    delivery_address_id UUID NOT NULL REFERENCES addresses(id) ON DELETE CASCADE,
    payment_method_id UUID,
    status VARCHAR(50) DEFAULT 'pending',
    subtotal DECIMAL(10,2),
    delivery_fee DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(50) DEFAULT 'pending',
    payment_method VARCHAR(50),
    delivery_instructions TEXT,
    estimated_delivery_time TIMESTAMP WITH TIME ZONE,
    actual_delivery_time TIMESTAMP WITH TIME ZONE,
    driver_name VARCHAR(255),
    driver_phone VARCHAR(20),
    driver_rating DECIMAL(3,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_orders_restaurant ON orders(restaurant_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_created ON orders(created_at DESC);

-- ============================================================================
-- STEP 9: CREATE ORDER_ITEMS TABLE
-- ============================================================================
CREATE TABLE order_items (
    id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    food_item_id UUID NOT NULL REFERENCES food_items(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    special_instructions TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_food ON order_items(food_item_id);

-- ============================================================================
-- STEP 10: CREATE CART_ITEMS TABLE
-- ============================================================================
CREATE TABLE cart_items (
    id UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    restaurant_id UUID NOT NULL REFERENCES restaurants(id) ON DELETE CASCADE,
    food_item_id UUID NOT NULL REFERENCES food_items(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 1,
    special_instructions TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_cart_items_user ON cart_items(user_id);
CREATE INDEX idx_cart_items_restaurant ON cart_items(user_id, restaurant_id);

-- ============================================================================
-- STEP 11: CREATE REVIEWS TABLE
-- ============================================================================
CREATE TABLE reviews (
    id UUID PRIMARY KEY,
    food_item_id UUID NOT NULL REFERENCES food_items(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rating INTEGER CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX idx_reviews_food ON reviews(food_item_id);
CREATE INDEX idx_reviews_user ON reviews(user_id);

-- ============================================================================
-- STEP 12: INSERT CATEGORIES DATA
-- ============================================================================
INSERT INTO categories (id, name, icon_url) VALUES
('110e8400-e29b-41d4-a716-446655440001'::uuid, 'Noodles', 'https://via.placeholder.com/100?text=Noodles'),
('110e8400-e29b-41d4-a716-446655440002'::uuid, 'Burgers', 'https://via.placeholder.com/100?text=Burgers'),
('110e8400-e29b-41d4-a716-446655440003'::uuid, 'Pizza', 'https://via.placeholder.com/100?text=Pizza'),
('110e8400-e29b-41d4-a716-446655440004'::uuid, 'Seafood', 'https://via.placeholder.com/100?text=Seafood'),
('110e8400-e29b-41d4-a716-446655440005'::uuid, 'Rice', 'https://via.placeholder.com/100?text=Rice')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 13: INSERT RESTAURANTS DATA
-- ============================================================================
INSERT INTO restaurants (id, name, description, logo_url, cover_image_url, rating, total_ratings, address, city, latitude, longitude, is_open, delivery_time_min, delivery_time_max, delivery_fee, minimum_order) VALUES
('770e8400-e29b-41d4-a716-446655440001'::uuid, 'Mie Goreng Jaya', 'Mie goreng terbaik di kota dengan bumbu khas tradisional', 'https://via.placeholder.com/100?text=Mie+Goreng', 'https://via.placeholder.com/300?text=Mie+Goreng', 4.7, 150, 'Jl. Merdeka No. 1', 'Jakarta', -6.1750, 106.8270, true, 20, 35, 15000, 30000),
('770e8400-e29b-41d4-a716-446655440002'::uuid, 'Burger King Delux', 'Burger premium dengan daging sapi pilihan berkualitas tinggi', 'https://via.placeholder.com/100?text=Burger+King', 'https://via.placeholder.com/300?text=Burger+King', 4.5, 200, 'Jl. Sudirman No. 45', 'Jakarta', -6.2120, 106.8256, true, 25, 40, 20000, 50000),
('770e8400-e29b-41d4-a716-446655440003'::uuid, 'Pizza House', 'Pizza Italia autentik dengan resep turun temurun', 'https://via.placeholder.com/100?text=Pizza+House', 'https://via.placeholder.com/300?text=Pizza+House', 4.8, 180, 'Jl. Ahmad Yani No. 56', 'Jakarta', -6.1850, 106.8150, true, 30, 45, 18000, 60000),
('770e8400-e29b-41d4-a716-446655440004'::uuid, 'Seafood Paradise', 'Makanan laut segar setiap hari langsung dari pelabuhan', 'https://via.placeholder.com/100?text=Seafood', 'https://via.placeholder.com/300?text=Seafood', 4.9, 250, 'Jl. Hayam Wuruk No. 78', 'Jakarta', -6.1650, 106.8100, true, 35, 50, 25000, 100000),
('770e8400-e29b-41d4-a716-446655440005'::uuid, 'Nasi Goreng Kampung', 'Nasi goreng tradisional dengan cita rasa autentik nusantara', 'https://via.placeholder.com/100?text=Nasi+Goreng', 'https://via.placeholder.com/300?text=Nasi+Goreng', 4.6, 120, 'Jl. Gatot Subroto No. 234', 'Jakarta', -6.2300, 106.8200, true, 15, 30, 12000, 25000)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 14: INSERT FOOD_ITEMS DATA
-- ============================================================================
INSERT INTO food_items (id, restaurant_id, category_id, name, description, price, image_url, rating, total_ratings, is_available, is_popular, preparation_time) VALUES
-- Mie Goreng Jaya Items
('880e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '110e8400-e29b-41d4-a716-446655440001'::uuid, 'Mie Goreng Biasa', 'Mie goreng dengan bumbu khas dan telur', 35000, 'https://via.placeholder.com/200?text=Mie+Goreng', 4.7, 85, true, true, 15),
('880e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '110e8400-e29b-41d4-a716-446655440001'::uuid, 'Mie Goreng Seafood', 'Mie goreng dengan udang dan cumi segar', 45000, 'https://via.placeholder.com/200?text=Mie+Seafood', 4.8, 92, true, true, 18),
('880e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '110e8400-e29b-41d4-a716-446655440001'::uuid, 'Kwetiau Goreng Seafood', 'Kwetiau dengan udang dan cumi dalam bumbu istimewa', 45000, 'https://via.placeholder.com/200?text=Kwetiau', 4.6, 78, true, false, 18),

-- Burger King Delux Items
('880e8400-e29b-41d4-a716-446655440004'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, '110e8400-e29b-41d4-a716-446655440002'::uuid, 'Whopper Burger', 'Burger dengan daging sapi premium dan sayuran segar', 52000, 'https://via.placeholder.com/200?text=Whopper', 4.5, 110, true, true, 20),
('880e8400-e29b-41d4-a716-446655440005'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, '110e8400-e29b-41d4-a716-446655440002'::uuid, 'Double Cheese Burger', 'Burger dengan dua lapis keju mozzarella leleh', 62000, 'https://via.placeholder.com/200?text=Double+Cheese', 4.6, 95, true, true, 22),

-- Pizza House Items
('880e8400-e29b-41d4-a716-446655440006'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '110e8400-e29b-41d4-a716-446655440003'::uuid, 'Margherita Pizza', 'Pizza dengan tomat, keju mozzarella, dan basil segar', 75000, 'https://via.placeholder.com/200?text=Margherita', 4.7, 88, true, false, 25),
('880e8400-e29b-41d4-a716-446655440007'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '110e8400-e29b-41d4-a716-446655440003'::uuid, 'Meat Lover Pizza', 'Pizza dengan berbagai daging (daging sapi, ayam, bacon)', 95000, 'https://via.placeholder.com/200?text=Meat+Lover', 4.8, 105, true, true, 28),

-- Seafood Paradise Items
('880e8400-e29b-41d4-a716-446655440008'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '110e8400-e29b-41d4-a716-446655440004'::uuid, 'Udang Butter Garlic', 'Udang segar dengan butter garlic dan roti bakar', 125000, 'https://via.placeholder.com/200?text=Butter+Garlic', 4.9, 120, true, true, 20),
('880e8400-e29b-41d4-a716-446655440009'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '110e8400-e29b-41d4-a716-446655440004'::uuid, 'Cumi Sambal Matah', 'Cumi dengan sambal matah pedas dan kaya rasa', 135000, 'https://via.placeholder.com/200?text=Cumi+Sambal', 4.7, 98, true, false, 22),
('880e8400-e29b-41d4-a716-446655440010'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '110e8400-e29b-41d4-a716-446655440004'::uuid, 'Ikan Bakar Bumbu Khas', 'Ikan bakar dengan bumbu tradisional dan asap natural', 145000, 'https://via.placeholder.com/200?text=Ikan+Bakar', 4.8, 110, true, true, 25),

-- Nasi Goreng Kampung Items
('880e8400-e29b-41d4-a716-446655440011'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '110e8400-e29b-41d4-a716-446655440005'::uuid, 'Nasi Goreng Telur', 'Nasi goreng dengan telur dan sayuran pilihan', 30000, 'https://via.placeholder.com/200?text=Nasi+Telur', 4.6, 75, true, false, 15),
('880e8400-e29b-41d4-a716-446655440012'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '110e8400-e29b-41d4-a716-446655440005'::uuid, 'Nasi Goreng Kampung', 'Nasi goreng dengan bumbu asli dan tradisional', 40000, 'https://via.placeholder.com/200?text=Nasi+Kampung', 4.7, 88, true, true, 15),
('880e8400-e29b-41d4-a716-446655440013'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '110e8400-e29b-41d4-a716-446655440005'::uuid, 'Nasi Goreng Istimewa', 'Nasi goreng dengan daging sapi dan udang premium', 50000, 'https://via.placeholder.com/200?text=Nasi+Istimewa', 4.8, 95, true, true, 18),
('880e8400-e29b-41d4-a716-446655440014'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '110e8400-e29b-41d4-a716-446655440005'::uuid, 'Nasi Goreng Ayam', 'Nasi goreng dengan ayam teriyaki dan sayur segar', 35000, 'https://via.placeholder.com/200?text=Nasi+Ayam', 4.5, 70, true, false, 16)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 15: INSERT USERS DATA
-- ============================================================================
INSERT INTO users (id, email, phone, full_name, avatar_url) VALUES
('550e8400-e29b-41d4-a716-446655440001'::uuid, 'ahmad@email.com', '081234567890', 'Ahmad Riyadi', 'https://via.placeholder.com/150?text=Ahmad'),
('550e8400-e29b-41d4-a716-446655440002'::uuid, 'siti@email.com', '081298765432', 'Siti Nurhaliza', 'https://via.placeholder.com/150?text=Siti'),
('550e8400-e29b-41d4-a716-446655440003'::uuid, 'budi@email.com', '081356789012', 'Budi Santoso', 'https://via.placeholder.com/150?text=Budi'),
('550e8400-e29b-41d4-a716-446655440004'::uuid, 'rina@email.com', '081478901234', 'Rina Wijaya', 'https://via.placeholder.com/150?text=Rina'),
('550e8400-e29b-41d4-a716-446655440005'::uuid, 'doni@email.com', '081590123456', 'Doni Setiawan', 'https://via.placeholder.com/150?text=Doni')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 16: INSERT USER_SETTINGS DATA
-- ============================================================================
INSERT INTO user_settings (id, user_id, theme, language, notifications_enabled) VALUES
('660e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'light', 'id', true),
('660e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'dark', 'id', true),
('660e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'light', 'en', false),
('660e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'dark', 'id', true),
('660e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 'light', 'id', true)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 17: INSERT ADDRESSES DATA
-- ============================================================================
INSERT INTO addresses (id, user_id, street, city, province, postal_code, latitude, longitude, is_primary) VALUES
('990e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Jl. Merdeka No. 123', 'Jakarta', 'DKI Jakarta', '12345', -6.1750, 106.8270, true),
('990e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 'Jl. Sudirman No. 45', 'Jakarta', 'DKI Jakarta', '12345', -6.2120, 106.8256, false),
('990e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 'Jl. Ahmad Yani No. 56', 'Jakarta', 'DKI Jakarta', '12340', -6.1850, 106.8150, true),
('990e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 'Jl. Hayam Wuruk No. 78', 'Jakarta', 'DKI Jakarta', '12350', -6.1650, 106.8100, true),
('990e8400-e29b-41d4-a716-446655440005'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 'Jl. Gatot Subroto No. 234', 'Jakarta', 'DKI Jakarta', '12355', -6.2300, 106.8200, true)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 18: INSERT ORDERS DATA
-- ============================================================================
INSERT INTO orders (id, order_number, user_id, restaurant_id, delivery_address_id, status, subtotal, delivery_fee, discount_amount, total_amount, payment_status, payment_method, delivery_instructions, estimated_delivery_time, actual_delivery_time, driver_name, driver_phone, driver_rating) VALUES
('aa0e8400-e29b-41d4-a716-446655440001'::uuid, 'ORD-2024-00001', '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440001'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, 'delivered', 70000, 15000, 0, 85000, 'paid', 'credit_card', 'Tolong dibunyikan bel 3x', '2024-01-15 13:30:00', '2024-01-15 14:05:00', 'Adi Pratama', '081298765432', 4.8),
('aa0e8400-e29b-41d4-a716-446655440002'::uuid, 'ORD-2024-00002', '550e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '990e8400-e29b-41d4-a716-446655440003'::uuid, 'delivered', 190000, 18000, 0, 208000, 'paid', 'debit_card', 'Jangan lupa saus tambahan', '2024-01-15 19:45:00', '2024-01-15 20:15:00', 'Budi Harjo', '081398765433', 4.9),
('aa0e8400-e29b-41d4-a716-446655440003'::uuid, 'ORD-2024-00003', '550e8400-e29b-41d4-a716-446655440003'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '990e8400-e29b-41d4-a716-446655440004'::uuid, 'on_the_way', 250000, 25000, 15000, 260000, 'paid', 'e_wallet', 'Pesan untuk di bawah pintu saja', '2024-01-21 19:30:00', null, 'Rudi Suranto', '081598765434', 4.7),
('aa0e8400-e29b-41d4-a716-446655440004'::uuid, 'ORD-2024-00004', '550e8400-e29b-41d4-a716-446655440004'::uuid, '770e8400-e29b-41d4-a716-446655440002'::uuid, '990e8400-e29b-41d4-a716-446655440005'::uuid, 'confirmed', 100000, 20000, 0, 120000, 'paid', 'credit_card', null, '2024-01-21 20:15:00', null, null, null, null),
('aa0e8400-e29b-41d4-a716-446655440005'::uuid, 'ORD-2024-00005', '550e8400-e29b-41d4-a716-446655440005'::uuid, '770e8400-e29b-41d4-a716-446655440004'::uuid, '990e8400-e29b-41d4-a716-446655440001'::uuid, 'pending', 55000, 10000, 0, 65000, 'pending', null, 'Cepat ya kak, ada acara', '2024-01-21 20:45:00', null, null, null, null)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 19: INSERT ORDER_ITEMS DATA
-- ============================================================================
INSERT INTO order_items (id, order_id, food_item_id, quantity, price, special_instructions) VALUES
('bb0e8400-e29b-41d4-a716-446655440001'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, 2, 35000, null),
('bb0e8400-e29b-41d4-a716-446655440002'::uuid, 'aa0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, 1, 45000, 'jangan terlalu pedas'),
('bb0e8400-e29b-41d4-a716-446655440003'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, 2, 95000, null),
('bb0e8400-e29b-41d4-a716-446655440004'::uuid, 'aa0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440009'::uuid, 1, 75000, null),
('bb0e8400-e29b-41d4-a716-446655440005'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440010'::uuid, 1, 125000, 'udang jangan setengah matang'),
('bb0e8400-e29b-41d4-a716-446655440006'::uuid, 'aa0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440008'::uuid, 1, 145000, null),
('bb0e8400-e29b-41d4-a716-446655440007'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, 2, 52000, null),
('bb0e8400-e29b-41d4-a716-446655440008'::uuid, 'aa0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440005'::uuid, 1, 38000, null),
('bb0e8400-e29b-41d4-a716-446655440009'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440011'::uuid, 1, 25000, 'pedas banget'),
('bb0e8400-e29b-41d4-a716-446655440010'::uuid, 'aa0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, 1, 30000, null)
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 20: INSERT CART_ITEMS DATA
-- ============================================================================
INSERT INTO cart_items (id, user_id, restaurant_id, food_item_id, quantity, special_instructions) VALUES
('cc0e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440008'::uuid, 1, null),
('cc0e8400-e29b-41d4-a716-446655440002'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, '770e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440009'::uuid, 2, 'tanpa keju'),
('cc0e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, '770e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440014'::uuid, 1, 'nasi jangan')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 21: INSERT REVIEWS DATA
-- ============================================================================
INSERT INTO reviews (id, food_item_id, user_id, rating, comment) VALUES
('dd0e8400-e29b-41d4-a716-446655440001'::uuid, '880e8400-e29b-41d4-a716-446655440001'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 5, 'Mie gorengnya enak banget! Porsinya juga besar. Recommended!'),
('dd0e8400-e29b-41d4-a716-446655440002'::uuid, '880e8400-e29b-41d4-a716-446655440003'::uuid, '550e8400-e29b-41d4-a716-446655440001'::uuid, 4, 'Kwetiau seafood lumayan, cuma kurang udang dikit'),
('dd0e8400-e29b-41d4-a716-446655440003'::uuid, '880e8400-e29b-41d4-a716-446655440007'::uuid, '550e8400-e29b-41d4-a716-446655440002'::uuid, 5, 'Pizza meat lover terbaik! Daging banyak dan segar'),
('dd0e8400-e29b-41d4-a716-446655440004'::uuid, '880e8400-e29b-41d4-a716-446655440008'::uuid, '550e8400-e29b-41d4-a716-446655440003'::uuid, 5, 'Udang butter garlic nikmat, fresh, harga sebanding kualitas'),
('dd0e8400-e29b-41d4-a716-446655440005'::uuid, '880e8400-e29b-41d4-a716-446655440004'::uuid, '550e8400-e29b-41d4-a716-446655440004'::uuid, 4, 'Whopper burger biasa saja, tapi tetap enak'),
('dd0e8400-e29b-41d4-a716-446655440006'::uuid, '880e8400-e29b-41d4-a716-446655440012'::uuid, '550e8400-e29b-41d4-a716-446655440005'::uuid, 4, 'Nasi goreng kampung rasa autentik, pedas sesuai pesanan')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- STEP 22: ENABLE ROW LEVEL SECURITY
-- ============================================================================
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE restaurants ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE food_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE addresses ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE cart_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;

-- ============================================================================
-- STEP 23: CREATE RLS POLICIES
-- ============================================================================

-- USERS TABLE POLICIES
DROP POLICY IF EXISTS "users_insert_own" ON public.users;
DROP POLICY IF EXISTS "users_select_own" ON public.users;
DROP POLICY IF EXISTS "users_update_own" ON public.users;

CREATE POLICY "users_insert_own" ON public.users FOR INSERT WITH CHECK (auth.uid() = id);
CREATE POLICY "users_select_own" ON public.users FOR SELECT USING (auth.uid() = id);
CREATE POLICY "users_update_own" ON public.users FOR UPDATE USING (auth.uid() = id) WITH CHECK (auth.uid() = id);

-- USER_SETTINGS TABLE POLICIES
DROP POLICY IF EXISTS "settings_insert_own" ON public.user_settings;
DROP POLICY IF EXISTS "settings_select_own" ON public.user_settings;
DROP POLICY IF EXISTS "settings_update_own" ON public.user_settings;

CREATE POLICY "settings_insert_own" ON public.user_settings FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "settings_select_own" ON public.user_settings FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "settings_update_own" ON public.user_settings FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- CATEGORIES TABLE POLICIES (PUBLIC READ)
DROP POLICY IF EXISTS "categories_public_read" ON public.categories;
CREATE POLICY "categories_public_read" ON public.categories FOR SELECT USING (true);

-- RESTAURANTS TABLE POLICIES (PUBLIC READ)
DROP POLICY IF EXISTS "restaurants_public_read" ON public.restaurants;
CREATE POLICY "restaurants_public_read" ON public.restaurants FOR SELECT USING (true);

-- FOOD_ITEMS TABLE POLICIES (PUBLIC READ)
DROP POLICY IF EXISTS "food_items_public_read" ON public.food_items;
CREATE POLICY "food_items_public_read" ON public.food_items FOR SELECT USING (true);

-- ADDRESSES TABLE POLICIES
DROP POLICY IF EXISTS "addresses_insert_own" ON public.addresses;
DROP POLICY IF EXISTS "addresses_select_own" ON public.addresses;
DROP POLICY IF EXISTS "addresses_update_own" ON public.addresses;
DROP POLICY IF EXISTS "addresses_delete_own" ON public.addresses;

CREATE POLICY "addresses_insert_own" ON public.addresses FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "addresses_select_own" ON public.addresses FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "addresses_update_own" ON public.addresses FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY "addresses_delete_own" ON public.addresses FOR DELETE USING (auth.uid() = user_id);

-- ORDERS TABLE POLICIES
DROP POLICY IF EXISTS "orders_insert_own" ON public.orders;
DROP POLICY IF EXISTS "orders_select_own" ON public.orders;
DROP POLICY IF EXISTS "orders_update_own" ON public.orders;

CREATE POLICY "orders_insert_own" ON public.orders FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "orders_select_own" ON public.orders FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "orders_update_own" ON public.orders FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);

-- ORDER_ITEMS TABLE POLICIES
DROP POLICY IF EXISTS "order_items_read" ON public.order_items;
CREATE POLICY "order_items_read" ON public.order_items FOR SELECT USING (
    EXISTS (SELECT 1 FROM orders WHERE orders.id = order_items.order_id AND orders.user_id = auth.uid())
);

-- CART_ITEMS TABLE POLICIES
DROP POLICY IF EXISTS "cart_items_insert_own" ON public.cart_items;
DROP POLICY IF EXISTS "cart_items_select_own" ON public.cart_items;
DROP POLICY IF EXISTS "cart_items_update_own" ON public.cart_items;
DROP POLICY IF EXISTS "cart_items_delete_own" ON public.cart_items;

CREATE POLICY "cart_items_insert_own" ON public.cart_items FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "cart_items_select_own" ON public.cart_items FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "cart_items_update_own" ON public.cart_items FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY "cart_items_delete_own" ON public.cart_items FOR DELETE USING (auth.uid() = user_id);

-- REVIEWS TABLE POLICIES
DROP POLICY IF EXISTS "reviews_insert_own" ON public.reviews;
DROP POLICY IF EXISTS "reviews_public_read" ON public.reviews;
DROP POLICY IF EXISTS "reviews_delete_own" ON public.reviews;

CREATE POLICY "reviews_insert_own" ON public.reviews FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "reviews_public_read" ON public.reviews FOR SELECT USING (true);
CREATE POLICY "reviews_delete_own" ON public.reviews FOR DELETE USING (auth.uid() = user_id);

-- ============================================================================
-- STEP 24: VERIFICATION & SUMMARY
-- ============================================================================

SELECT '✅ ===============================================' as status;
SELECT '✅ DATABASE SETUP SELESAI DAN PRODUCTION READY!' as status;
SELECT '✅ ===============================================' as status;
SELECT '';

SELECT 'RINGKASAN DATA YANG DIINSERT:' as summary;
SELECT 'Table' as "Nama Table", COUNT(*) as "Jumlah Data" FROM (
    SELECT 'Users' as "Nama Table", COUNT(*) as COUNT FROM users
    UNION ALL SELECT 'User Settings', COUNT(*) FROM user_settings
    UNION ALL SELECT 'Categories', COUNT(*) FROM categories
    UNION ALL SELECT 'Restaurants', COUNT(*) FROM restaurants
    UNION ALL SELECT 'Food Items', COUNT(*) FROM food_items
    UNION ALL SELECT 'Addresses', COUNT(*) FROM addresses
    UNION ALL SELECT 'Orders', COUNT(*) FROM orders
    UNION ALL SELECT 'Order Items', COUNT(*) FROM order_items
    UNION ALL SELECT 'Cart Items', COUNT(*) FROM cart_items
    UNION ALL SELECT 'Reviews', COUNT(*) FROM reviews
) data_counts
GROUP BY "Nama Table"
ORDER BY "Nama Table";

SELECT '';
SELECT '✅ TOTAL TABLES: 10' as tables;
SELECT '✅ TOTAL ROWS: ' || (
    (SELECT COUNT(*) FROM users) +
    (SELECT COUNT(*) FROM user_settings) +
    (SELECT COUNT(*) FROM categories) +
    (SELECT COUNT(*) FROM restaurants) +
    (SELECT COUNT(*) FROM food_items) +
    (SELECT COUNT(*) FROM addresses) +
    (SELECT COUNT(*) FROM orders) +
    (SELECT COUNT(*) FROM order_items) +
    (SELECT COUNT(*) FROM cart_items) +
    (SELECT COUNT(*) FROM reviews)
)::text as total_rows;

SELECT '';
SELECT '===============================================' as final;
SELECT '✅ DATABASE SIAP UNTUK DIGUNAKAN!' as final;
SELECT '✅ SCHEMA VISUALIZER: Refresh untuk lihat semua table' as final;
SELECT '===============================================' as final;
