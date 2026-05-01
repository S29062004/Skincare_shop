-- BƯỚC 1: Tạo Database
CREATE DATABASE skincare_shop1;
GO

USE skincare_shop1;
GO

-- BƯỚC 2: Tạo Bảng Users
CREATE TABLE users (
    user_id INT IDENTITY PRIMARY KEY,
    username NVARCHAR(100) UNIQUE NOT NULL,
    password NVARCHAR(100) NOT NULL,
    email NVARCHAR(150),
    full_name NVARCHAR(150),
    phone NVARCHAR(30),
    address NVARCHAR(250),
    created_at DATETIME DEFAULT GETDATE(),
    role NVARCHAR(30) DEFAULT 'user'
);

go
-- BƯỚC 3: Tạo Bảng Categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    category_name NVARCHAR(100) NOT NULL,
    description NTEXT  
);
go
-- BƯỚC 4: Tạo Bảng Products
CREATE TABLE products (
    product_id INT PRIMARY KEY IDENTITY(1,1),
    product_name NVARCHAR(200) NOT NULL,
    category_id INT,
    description NTEXT,
    price DECIMAL(10,2) NOT NULL,
    discount_price DECIMAL(10,2),
    image_url VARCHAR(255),
    stock_quantity INT DEFAULT 0,
    is_new BIT DEFAULT 0,
    is_sale BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
go
-- BƯỚC 5: Tạo Bảng Orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    status NVARCHAR(50) DEFAULT 'Pending',
    shipping_address TEXT,
    phone VARCHAR(20),
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
go
-- BƯỚC 6: Tạo Bảng Order Details
CREATE TABLE order_details (
    detail_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
go
-- BƯỚC 7: Tạo Bảng Contacts
CREATE TABLE contacts (
    contact_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL,
    subject NVARCHAR(200),
    message NTEXT,
    created_at DATETIME DEFAULT GETDATE()
);
go
CREATE TABLE messages (
    message_id INT IDENTITY PRIMARY KEY,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    msg_text NVARCHAR(1000),
    sent_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (sender_id) REFERENCES users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES users(user_id)
);

PRINT '✓ Tất cả bảng đã tạo thành công!';
GO

-- BƯỚC 8: Thêm 6 Danh Mục Sản Phẩm
INSERT INTO categories (category_name, description) VALUES
(N'Sữa rửa mặt', N'Sản phẩm làm sạch da mặt'),
(N'Kem dưỡng da', N'Sản phẩm dưỡng ẩm và nuôi dưỡng da'),
(N'Serum', N'Tinh chất dưỡng da cao cấp'),
(N'Mặt nạ', N'Sản phẩm chăm sóc da chuyên sâu'),
(N'Kem chống nắng', N'Sản phẩm bảo vệ da khỏi tia UV'),
(N'Tẩy trang', N'Sản phẩm tẩy trang và làm sạch sâu');

PRINT '✓ Đã thêm 6 danh mục sản phẩm!';
GO

-- BƯỚC 9: Thêm 30 Sản Phẩm Mẫu
INSERT INTO products (product_name, category_id, description, price, discount_price, image_url, stock_quantity, is_new, is_sale) VALUES
(N'Sữa Rửa Mặt Cetaphil Gentle', 1, N'Sữa rửa mặt dịu nhẹ cho mọi loại da', 285000, 250000, 'cetaphil-cleanser.jpg', 50, 1, 1),
(N'Sữa Rửa Mặt La Roche-Posay', 1, N'Làm sạch sâu cho da dầu mụn', 320000, NULL, 'laroche-effaclar.jpg', 35, 0, 0),
(N'Sữa Rửa Mặt CeraVe Foaming', 1, N'Sữa rửa mặt dạng bọt cho da dầu', 295000, 270000, 'cerave-foaming.jpg', 40, 0, 1),
(N'Kem Dưỡng Neutrogena Hydro', 2, N'Cấp ẩm tức thì với hyaluronic acid', 350000, NULL, 'neutrogena-hydroboost.jpg', 60, 1, 0),
(N'Kem Dưỡng CeraVe', 2, N'Kem dưỡng ẩm 24h cho da khô', 380000, 340000, 'cerave-moisturizing.jpg', 45, 0, 1),
(N'Kem Dưỡng Innisfree Green Tea', 2, N'Dưỡng ẩm từ trà xanh tự nhiên', 420000, NULL, 'innisfree-greentea.jpg', 30, 1, 0),
(N'Serum Vitamin C The Ordinary', 3, N'Serum vitamin C 23% làm sáng da', 450000, 399000, 'ordinary-vitaminc.jpg', 25, 0, 1),
(N'Serum Hyaluronic Acid', 3, N'Cấp ẩm sâu với HA 2%', 280000, NULL, 'ordinary-ha.jpg', 40, 0, 0),
(N'Serum Niacinamide', 3, N'Giảm mụn và se khít lỗ chân lông', 320000, 290000, 'ordinary-niacinamide.jpg', 55, 1, 1),
(N'Mặt Nạ Innisfree', 4, N'Mặt nạ giấy chiết xuất tự nhiên', 25000, NULL, 'innisfree-mask.jpg', 200, 0, 0),
(N'Mặt Nạ Laneige Sleep', 4, N'Mặt nạ ngủ cấp ẩm chuyên sâu', 550000, 490000, 'laneige-sleeping.jpg', 20, 1, 1),
(N'Mặt Nạ Aztec Clay', 4, N'Mặt nạ đất sét thải độc', 380000, NULL, 'aztec-clay.jpg', 35, 0, 0),
(N'Kem Chống Nắng La Roche', 5, N'Chống nắng phổ rộng SPF 50+', 480000, 450000, 'laroche-anthelios.jpg', 50, 1, 1),
(N'Kem Chống Nắng Bioré', 5, N'Kem chống nắng dạng gel nhẹ', 220000, NULL, 'biore-uv.jpg', 70, 0, 0),
(N'Kem Chống Nắng Skin Aqua', 5, N'Chống nắng kiêm trang điểm', 195000, 175000, 'skinaqua-toneup.jpg', 60, 0, 1),
(N'Tẩy Trang Bioderma', 6, N'Nước tẩy trang dịu nhẹ', 380000, NULL, 'bioderma-h2o.jpg', 45, 1, 0),
(N'Dầu Tẩy DHC', 6, N'Dầu tẩy trang làm sạch sâu', 520000, 480000, 'dhc-cleansing.jpg', 30, 0, 1),
(N'Nước Tẩy Garnier Micellar', 6,N'Nước tẩy trang công nghệ Micellar', 145000, NULL, 'garnier-micellar.jpg', 80, 0, 0),
(N'Sữa Hada Labo Foam', 1,N'Sữa rửa mặt cấp ẩm từ Nhật', 180000, 160000, 'hadalabo-foam.jpg', 55, 0, 1),
(N'Sữa Senka Perfect', 1,N'Sữa rửa mặt tạo bọt mịn', 120000, NULL, 'senka-whip.jpg', 65, 0, 0),
(N'Kem Kiehl Ultra', 2,N'Kem dưỡng ẩm 24h cao cấp', 850000, 799000, 'kiehls-ultra.jpg', 20, 1, 1),
(N'Kem Clinique', 2,N'Gel dưỡng ẩm tươi mát', 920000, NULL, 'clinique-moisture.jpg', 15, 1, 0),
(N'Serum Retinol', 3,N'Serum retinol chống lão hóa', 380000, 350000, 'ordinary-retinol.jpg', 30, 0, 1),
(N'SK-II Essence', 3,N'Tinh chất dưỡng da huyền thoại', 2850000, NULL, 'skii-essence.jpg', 10, 1, 0),
(N'Estee Lauder ANR', 3,N'Serum phục hồi da ban đêm', 2450000, 2200000, 'esteelauder-anr.jpg', 12, 1, 1),
(N'Mặt Nạ Origins', 4,N'Mặt nạ than hoạt tính thải độc', 680000, NULL, 'origins-charcoal.jpg', 25, 0, 0),
(N'Kem Anessa', 5,N'Chống nắng bền màu', 580000, 550000, 'anessa-uv.jpg', 40, 1, 1),
(N'Kem Eucerin', 5,N'Chống nắng dạng gel cho da dầu', 420000, NULL, 'eucerin-sun.jpg', 35, 0, 0),
(N'Banila Zero', 6,N'Sáp tẩy trang Hàn Quốc', 380000, 340000, 'banila-zero.jpg', 45, 0, 1),
(N'Simple Micellar', 6,N'Nước tẩy trang không cồn', 125000, NULL, 'simple-micellar.jpg', 75, 0, 0);

PRINT '✓ Đã thêm 30 sản phẩm!';
GO

-- BƯỚC 10: Kiểm tra dữ liệu

GO
select * from products
ALTER TABLE orders ADD payment_method NVARCHAR(30) DEFAULT 'QR';
ALTER TABLE orders ADD status NVARCHAR(30) DEFAULT N'Chờ xác nhận';
ALTER TABLE orders ADD delivery_status NVARCHAR(30) DEFAULT N'Đang Giao';

