CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10,2),
    duration INT 
);

INSERT INTO Course (title, instructor, price, duration) VALUES
('SQL Fundamentals', 'Nguyễn Văn A', 800000.00, 25),
('Advanced SQL for Data Analysis', 'Trần Thị B', 1500000.00, 40),
('Python for Beginners', 'Lê Văn C', 600000.00, 30),
('Java Core & OOP', 'Phạm Thị D', 1200000.00, 35),
('Web Development with React', 'Hoàng Văn E', 1800000.00, 50),
('SQL Demo: Query Optimization', 'Đặng Thị F', 500000.00, 20);

UPDATE Course
SET price = price * 1.15
WHERE duration > 30;

DELETE FROM Course
WHERE LOWER(title) LIKE '%demo%';

SELECT * FROM Course
WHERE LOWER(title) LIKE '%sql%';

SELECT * FROM Course
WHERE price BETWEEN 500000.00 AND 2000000.00
ORDER BY price DESC
LIMIT 3;
