-- =============================================
-- Genç Cafe - Database Schema
-- =============================================

CREATE DATABASE IF NOT EXISTS genccafe_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE genccafe_db;

-- ---------------------------------------------
-- Admins Table
-- ---------------------------------------------
CREATE TABLE IF NOT EXISTS admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Default admin: username = admin, password = admin123
INSERT INTO admins (username, password) VALUES
('admin', '$2y$10$8K1p/a0dL1LXMIgoEDFrwOfc7MKbfXjU0Kly3v6Y5wI1VCKxK2W6i');

-- ---------------------------------------------
-- Items Table (Drinks & Cakes)
-- ---------------------------------------------
CREATE TABLE IF NOT EXISTS items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    category ENUM('Drink', 'Cake') NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    image VARCHAR(255) DEFAULT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ---------------------------------------------
-- Sample Data
-- ---------------------------------------------
INSERT INTO items (name, category, price, image, description) VALUES
('Türk Kahvesi', 'Drink', 45.00, NULL, 'Geleneksel Türk kahvesi, ince öğütülmüş kahve çekirdeklerinden özenle hazırlanır. Köpüklü sunumuyla damak zevkinize hitap eden eşsiz bir lezzet deneyimi sunar. Yanında lokum ile servis edilir.'),
('Latte', 'Drink', 65.00, NULL, 'Özel harman espresso shot ve buharla ısıtılmış sütten hazırlanan kremamsı latte. Üzerinde latte art ile servis edilir. Vanilya, karamel veya fındık şurubu eklenebilir.'),
('Cappuccino', 'Drink', 60.00, NULL, 'İtalyan usulü cappuccino, eşit oranda espresso, buharda ısıtılmış süt ve süt köpüğünden oluşur. Üzerine kakao serpilmiş haliyle sunulur.'),
('Mocha', 'Drink', 70.00, NULL, 'Espresso, çikolata sosu ve buharla ısıtılmış sütün mükemmel uyumu. Üzerinde çırpılmış krema ve çikolata sosu ile servis edilir. Çikolata severlerin favorisi.'),
('Filtre Kahve', 'Drink', 50.00, NULL, 'Özel harman çekirdeklerden yavaş demleme yöntemiyle hazırlanan filtre kahvemiz. Zengin aroması ve yumuşak içimi ile gün boyu enerjinizi yüksek tutar.'),
('Limonata', 'Drink', 40.00, NULL, 'Taze sıkılmış limon suyu, nane yaprakları ve özel şeker şurubu ile hazırlanan ev yapımı limonata. Sıcak yaz günlerinin vazgeçilmez serinletici içeceği.'),
('Cheesecake', 'Cake', 85.00, NULL, 'New York usulü klasik cheesecake. Kremalı peynir dolgusu ve çıtır bisküvi tabanı ile hazırlanır. Üzerinde mevsim meyveleri ile servis edilir.'),
('Tiramisu', 'Cake', 90.00, NULL, 'İtalyan mutfağının efsanevi tatlısı. Espresso ile ıslatılmış kedi dili bisküvileri, mascarpone kreması ve kakao tozu ile katman katman hazırlanır.'),
('Brownie', 'Cake', 75.00, NULL, 'Yoğun çikolatalı, içi yumuşak dışı hafif çıtır brownie. Belçika çikolatasıyla hazırlanır, yanında dondurma ile servis edilir.'),
('San Sebastian', 'Cake', 95.00, NULL, 'Bask usulü yanık cheesecake. Yüksek ısıda pişirilerek üzeri karamelize edilmiş, içi kremamsı kıvamını koruyan özel tarifimiz. Genç Cafe\'nin en sevilen tatlısı.'),
('Magnolia', 'Cake', 80.00, NULL, 'Amerikan tarzı magnolia tatlısı. Hafif muhallebi kreması, taze muz dilimleri ve vanilya bisküvileriyle hazırlanan ferahlatıcı bir lezzet.'),
('Supangle', 'Cake', 65.00, NULL, 'Geleneksel Türk mutfağından çikolatalı supangle. Bitter çikolata ile hazırlanan yoğun puding, hindistan cevizi ile süslenerek servis edilir.');
