USE session15_ex;

CREATE TABLE user
(
    user_id    INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    password   VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE category
(
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE product
(
    product_id  VARCHAR(10) PRIMARY KEY,
    name        VARCHAR(100)   NOT NULL UNIQUE,
    price       DECIMAL(15, 2) NOT NULL CHECK (price > 0),
    stock       INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES category (category_id)
);

CREATE TABLE `Order`
(
    order_id     INT AUTO_INCREMENT PRIMARY KEY,
    user_id      INT,
    total_amount DECIMAL(15, 2),
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES user (user_id)
);

CREATE TABLE order_detail
(
    order_id      INT,
    product_id    VARCHAR(10),
    quantity      INT            NOT NULL CHECK (quantity > 0),
    price_at_time DECIMAL(15, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES `Order` (order_id),
    FOREIGN KEY (product_id) REFERENCES product (product_id)
);

INSERT INTO category(name, description) VALUE
    ('Điện tử', 'Thiết bị công nghệ'),
    ('Thời trang', 'Quần áo, phụ kiện'),
    ('Gia dụng', 'Đồ dùng gia đình'),
    ('Thể thao', 'Thiết bị thể thao'),
    ('Sách', 'Sách học, kỹ năng, kỹ thuật');

INSERT INTO user(name, email, password) VALUE
    ('Nguyễn Văn An', 'annv@gmail.com', '123456'),
    ('Trần Thị Bình', 'binhtt@rikkeisoft.com', '123456'),
    ('Lê Văn Chiến', 'chienlv@rikkei.academy.com', '123456'),
    ('Nguyễn Hà Quyên', 'quyennh@rikkei.education.com', '123456'),
    ('Võ Văn Hải', 'haivv@rikkei.education.com', '123456');

INSERT INTO product(product_id, name, price, stock, category_id) VALUE
    ('P001', 'Iphone 14', 20000000, 10, 1),
    ('P002', 'Laptop Dell XPS', 30000000, 5, 1),
    ('P003', 'Áo thun nam', 250000, 50, 2),
    ('P004', 'Quần jeans nữ', 400000, 40, 2),
    ('P005', 'Nồi cơm điện Sharp', 800000, 20, 3);

INSERT INTO `Order`(user_id, total_amount, created_at) VALUE
    (1, 20200000, '2024-06-01'),
    (2, 325000, '2024-06-01'),
    (3, 800000, '2024-06-02'),
    (4, 1500000, '2024-06-02'),
    (5, 700000, '2024-08-03'),
    (1, 150000, '2024-08-03'),
    (2, 3000000, '2024-08-03'),
    (3, 400000, '2024-08-03'),
    (4, 600000, '2024-09-20'),
    (5, 800000, '2024-09-20');

INSERT INTO order_detail(order_id, product_id, quantity, price_at_time) VALUE
    (1, 'P001', 1, 20000000),
    (1, 'P003', 1, 250000),
    (2, 'P004', 1, 400000),
    (2, 'P005', 1, 800000),
    (3, 'P003', 2, 250000),
    (4, 'P002', 1, 30000000),
    (5, 'P005', 1, 800000),
    (6, 'P001', 1, 20000000),
    (7, 'P002', 1, 30000000),
    (8, 'P004', 1, 400000),
    (9, 'P003', 2, 250000),
    (10, 'P005', 1, 800000);

# 2.1. Truy vấn cơ bản
# Liệt kê tất cả người dùng trong hệ thống.
SELECT *
FROM user;
# Liệt kê tên và giá của tất cả sản phẩm.
SELECT name, price
FROM product;
# Liệt kê tên danh mục và mô tả.
SELECT name, description
FROM category;
# Liệt kê mã sản phẩm, tên và số lượng tồn kho.
SELECT product_id, name, stock
FROM product;
# Liệt kê đơn hàng gồm order_id, user_id, total_amount.
SELECT order_id, user_id, total_amount
FROM `Order`;
# Liệt kê các bản ghi trong bảng Order_Detail.
SELECT *
FROM order_detail;

# 2.2. Truy vấn có điều kiện
# Liệt kê người dùng có email kết thúc bằng “@gmail.com”.
SELECT *
FROM user
WHERE email LIKE '%@gmail.com';
# Liệt kê sản phẩm có giá trên 1 triệu đồng.
SELECT *
FROM product
WHERE price > 1000000;
# Liệt kê đơn hàng có tổng tiền lớn hơn 5 triệu.
SELECT *
FROM `Order`
WHERE total_amount > 5000000;
# Liệt kê sản phẩm còn hàng (stock > 0).
SELECT *
FROM product
WHERE stock > 0;
# Liệt kê đơn hàng được tạo sau ngày 2024-06-05.
SELECT *
FROM `Order`
WHERE created_at > '2024-06-05';
# Liệt kê danh mục có tên là “Sách”.
SELECT *
FROM category
WHERE name = 'Sách';



# 2.3. Truy vấn có nhóm dữ liệu
# Đếm số lượng sản phẩm thuộc mỗi danh mục.
SELECT category_id, COUNT(*) AS so_luong_san_pham
FROM product
GROUP BY category_id;
# Tính tổng số lượng tồn kho theo từng danh mục sản phẩm.
SELECT category_id, SUM(stock) AS tổng_sô_lượng_tồn_kho
FROM product
GROUP BY category_id;
# Tính tổng tiền mỗi người đã đặt hàng (theo user_id).
SELECT user_id, SUM(total_amount) AS tong_tien
FROM `Order`
GROUP BY user_id;
# Tính số lượng đơn hàng của mỗi người dùng.
SELECT user_id, COUNT(*) AS so_luong_don_hang
FROM `Order`
GROUP BY user_id;
# Tính số lượng sản phẩm khác nhau trong từng đơn hàng.
SELECT order_id, COUNT(DISTINCT product_id) AS so_luong_san_pham_khac_nhau
FROM order_detail
GROUP BY order_id;
# Liệt kê các người dùng có tổng số tiền đơn hàng > 10 triệu.
SELECT user_id
FROM `Order`
GROUP BY user_id
HAVING SUM(total_amount) > 10000000;
# Liệt kê danh mục có tổng số sản phẩm tồn kho > 100.
SELECT category_id
FROM product
GROUP BY category_id
HAVING SUM(stock) > 100;
# Liệt kê đơn hàng có nhiều hơn 2 loại sản phẩm.
SELECT order_id
FROM order_detail
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) > 2;
# Liệt kê người dùng có hơn 1 đơn hàng.
SELECT user_id
FROM `Order`
GROUP BY user_id
HAVING COUNT(order_id) > 1;


# 2.4. Truy vấn sử dụng đầy đủ các mệnh đề
# Liệt kê 5 sản phẩm có giá cao nhất
SELECT*
FROM product
ORDER BY price DESC
LIMIT 5;
# Liệt kê tên sản phẩm và giá, sắp xếp theo price tăng dần
SELECT name, price
FROM product
ORDER BY price ASC;
# Liệt kê tất cả đơn hàng, hiển thị thêm cột VAT = 10% tổng tiền.
SELECT *, total_amount * 0.1 AS vat
FROM `Order`;


# 2.5. Truy vấn lồng
# Liệt kê sản phẩm có giá cao hơn giá trung bình của tất cả sản phẩm.
SELECT *
FROM product
WHERE price > (SELECT AVG(price) FROM product);

SET @avg_price = (SELECT AVG(price)
                  FROM product);
SELECT *
FROM product
WHERE price > @avg_price;

# Liệt kê người dùng đã từng đặt ít nhất 1 đơn hàng.
SELECT *
FROM user
WHERE user_id IN (SELECT user_id FROM `Order`);
# Liệt kê tên sản phẩm xuất hiện trong đơn hàng có tổng tiền > 20 triệu.
SELECT name
FROM product
WHERE product_id IN (SELECT product_id FROM order_detail
WHERE order_id IN (SELECT order_id
    FROM `Order`
    WHERE total_amount
    > 20000000));

# Liệt kê đơn hàng chứa sản phẩm thuộc danh mục “Điện tử”.
SELECT *
FROM `Order`
WHERE order_id IN (SELECT order_id
FROM order_detail
WHERE product_id IN (SELECT product_id
    FROM product
    WHERE category_id = (SELECT category_id
        FROM category
        WHERE name = 'Điện tử')));