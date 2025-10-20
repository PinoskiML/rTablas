CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT,
    creation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id)
);

INSERT INTO categories (id, name, description) VALUES
(1, 'Divination', 'Tools and items for fortune telling and prophecy'),
(2, 'Ritual Objects', 'Items used in magical ceremonies and rituals'),
(3, 'Magical Herbs', 'Dried plants and herbs with magical properties');

INSERT INTO products (name, price, stock, category_id) VALUES
('Tarot Deck - Rider-Waite', 24.99, 15, 1),
('Crystal Ball - Clear Quartz', 89.95, 5, 1),
('Athame Ritual Dagger', 45.50, 8, 2),
('Handcrafted Oak Wand', 35.99, 12, 2),
('Dried Sage Bundle', 12.50, 30, 3),
('Mandrake Root', 18.75, 7, 3);

SELECT 
    p.name AS product,
    p.price AS price,
    c.name AS category
FROM 
    products p
JOIN 
    categories c ON p.category_id = c.id
ORDER BY 
    c.name, p.price DESC;

SELECT 
    c.name AS category,
    COUNT(p.id) AS product_count,
    AVG(p.price) AS average_price
FROM 
    categories c
LEFT JOIN 
    products p ON c.id = p.category_id
GROUP BY 
    c.id, c.name
ORDER BY 
    product_count DESC;

SELECT 
    c.name AS category,
    p.name AS most_expensive_product,
    p.price AS price
FROM 
    categories c
JOIN 
    products p ON c.id = p.category_id
WHERE 
    (c.id, p.price) IN (
        SELECT 
            category_id, 
            MAX(price)
        FROM 
            products
        GROUP BY 
            category_id
    )
ORDER BY 
    p.price DESC;