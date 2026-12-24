-- C3.1 Количество авторов
SELECT count(*) FROM authors;

-- C3.2 Количество книг
SELECT count(*) FROM books;

-- C3.3 Книги раньше 1880 года
SELECT title, year FROM books WHERE year < 1880;

-- C3.4 Количество книг Достоевского
SELECT count(*) FROM books WHERE author_id = 2;

-- C3.5 Книги дороже 500 и в наличии
SELECT title, price FROM books WHERE price > 500 AND in_stock = true;

-- C3.6 Авторы, родившиеся после 1850
SELECT name, born_year FROM authors WHERE born_year > 1850;

-- C3.7 Книги 1865–1875
SELECT title, year FROM books WHERE year >= 1865 AND year <= 1875;

-- C3.8 Количество книг Чехова
SELECT count(*) FROM books WHERE author_id = 3;

-- C3.9 Авторы без страны
SELECT name FROM authors WHERE country IS NULL;

-- C3.10 Книги Толстого с AS
SELECT title AS "Title", year AS "Year" FROM books WHERE author_id = 1;

-- C4.1 Цены Достоевского +10%
UPDATE books SET price = price * 1.10 WHERE author_id = 2;

-- C4.2 Книги до 1870 — нет в наличии
UPDATE books SET in_stock = false WHERE year < 1870;

-- C4.3 Удалить "Ward No. 6"
DELETE FROM books WHERE title = 'Ward No. 6';

-- C4.4 Добавить Тургенева
INSERT INTO authors (name, country, born_year) VALUES ('Ivan Turgenev', 'Russia', 1818);

-- C4.4 Найти id Тургенева
SELECT id FROM authors WHERE name = 'Ivan Turgenev';

-- C4.4 Добавить его книгу (id=7)
INSERT INTO books (title, author_id, year, price)
VALUES ('Fathers and Sons', 7, 1862, 400.00);

-- E1. Добавить столбец pages и заполнить три книги
ALTER TABLE books ADD COLUMN pages INTEGER CHECK (pages IS NULL OR pages > 0);

UPDATE books SET pages = 1200 WHERE title = 'War and Peace';
UPDATE books SET pages = 800  WHERE title = 'Anna Karenina';
UPDATE books SET pages = 500  WHERE title = 'Crime and Punishment';

SELECT title, pages FROM books WHERE pages IS NOT NULL;