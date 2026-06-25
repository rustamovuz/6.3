-- 1. Jadvallarni yaratish
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    price NUMERIC(15, 2) NOT NULL
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT DEFAULT 1,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_orders_product
        FOREIGN KEY (product_id) REFERENCES products(id)
        ON DELETE RESTRICT
);

-- 2. Yangi ma'lumotlarni kiritish
INSERT INTO customers (full_name, phone) VALUES
  ('Anvar Karimov',     '+998931112233'),
  ('Dilnoza Umarova',   '+998944445566'),
  ('Rustam Aliev',      '+998907778899'),
  ('Madina Axmedova',   '+998971234567'),
  ('Farrux Toshpulatov', '+998999876543');

INSERT INTO products (name, price) VALUES
  ('BYD Song Plus EV',  380000000),
  ('Chevrolet Tahoe',   1050000000),
  ('Kia K5',            340000000),
  ('Chery Tiggo 7 Pro', 290000000),
  ('Tesla Model Y',     520000000);

INSERT INTO orders (customer_id, product_id, quantity) VALUES
  (1, 1, 1),
  (2, 3, 1), 
  (3, 2, 2), 
  (4, 4, 1), 
  (5, 1, 1), 
  (1, 4, 1); 
-- 3. JOIN so'rovlari
-- Mijozlar va ularning xaridlari 
SELECT
    c.full_name AS mijoz,
    p.name      AS avtomobil,
    o.quantity  AS miqdor
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN products  p ON o.product_id  = p.id;

-- Hali birorta ham sotilmagan avtomobillar 
SELECT
    p.name     AS avtomobil,
    o.id       AS buyurtma_id
FROM products p
LEFT JOIN orders o ON p.id = o.product_id
WHERE o.id IS NULL;

-- Barcha ma'lumotlar 
SELECT
    c.full_name AS mijoz,
    p.name      AS avtomobil
FROM orders o
FULL JOIN customers c ON o.customer_id = c.id
FULL JOIN products  p ON o.product_id  = p.id;


-------------kutubxona----------------
-- 1. Jadvallarni yaratish
CREATE TABLE readers (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL
);

CREATE TABLE book_loans (
    id SERIAL PRIMARY KEY,
    reader_id INT NOT NULL,
    book_id   INT NOT NULL,
    CONSTRAINT fk_loan_reader
        FOREIGN KEY (reader_id) REFERENCES readers(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_loan_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
);

-- 2. Ma'lumotlarni kiritish
INSERT INTO readers (full_name) VALUES 
  ('Asilbek Jumanov'), 
  ('Zilola Qosimova'),
  ('Otabek Ergashev');

INSERT INTO books (title) VALUES 
  ('O''tkan kunlar - Abdulla Qodiriy'), 
  ('Alkimyogar - Paulo Koelo'), 
  ('Sariq devni minib - Xudoyberdi To''xtaboyev'),
  ('Diqqat - Kal Nyuport');

INSERT INTO book_loans (reader_id, book_id) VALUES 
  (1, 1), 
  (1, 2),
  (2, 2), 
  (3, 3); 