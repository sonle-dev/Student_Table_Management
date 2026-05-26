CREATE DATABASE StudentDB;
CREATE SCHEMA university;
SET search_path TO university;

DROP TABLE IF EXISTS students;

CREATE TABLE students
(
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    birth_year INT NOT NULL,
    major VARCHAR(50) NOT NULL,
    gpa DECIMAL(3,2),
    CONSTRAINT chk_students_birth_year CHECK(birth_year > 1900),
    CONSTRAINT chk_students_gpa CHECK(gpa IS NULL OR (gpa >= 0 AND gpa <= 4.00))
);

INSERT INTO students
(full_name, gender, birth_year, major, gpa)
VALUES
    ('Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.60),
    ('Trần Thị Bích Ngọc', 'Nữ', 2001, 'Kinh tế', 3.20),
    ('Lê Quốc Cường', 'Nam', 2003, 'CNTT', 2.70),
    ('Phạm Minh Anh', 'Nữ', 2000, 'Luật', 3.90),
    ('Nguyễn Văn A', 'Nam', 2002, 'CNTT', 3.60),
    ('Lưu Đức Tài', NULL, 2004, 'Cơ khí', NULL),
    ('Võ Thị Thu Hằng', 'Nữ', 2001, 'CNTT', 3.00);


INSERT INTO students
(full_name, gender, birth_year,major, gpa)
VALUES
    ('Phan Hoàng Nam','Nam', 2003, 'CNTT',3.80 );

UPDATE students
SET gpa=3.40
WHERE  full_name = 'Lê Quốc Cường';

DELETE FROM students
WHERE gpa IS NULL;

SELECT
id,
full_name,
gender,
birth_year,
major,
gpa
FROM students
WHERE major = 'CNTT'
AND gpa >= 3.00
LIMIT 3;

SELECT DISTINCT major
FROM students

SELECT
id,
full_name,
gender,
birth_year,
major,
gpa
FROM students
WHERE major = 'CNTT'
ORDER BY gpa DESC, full_name ASC;

SELECT
id,
full_name,
gender,
birth_year,
major,
gpa
FROM students
WHERE full_name ILIKE 'Nguyễn%';

SELECT
id,
full_name,
gender,
birth_year,
major,
gpa
FROM students
WHERE birth_year BETWEEN 2001 AND 2003;


