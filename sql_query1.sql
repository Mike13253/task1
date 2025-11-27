use bookdb
DROP TABLE books;
DROP TABLE books_summary;
truncate books;
CREATE TABLE books (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255),
    genre VARCHAR(100),
    publisher VARCHAR(255),
    year INT,
    price_raw VARCHAR(50)
);

select * from books;

CREATE TABLE books_summary AS
SELECT
    year AS publication_year,
    COUNT(*) AS book_count,
    ROUND(
        AVG(
            CASE
                WHEN price_raw LIKE '€%' 
                    THEN CAST(SUBSTRING(price_raw, 2) AS DECIMAL(10,2)) * 1.2
                ELSE 
                    CAST(SUBSTRING(price_raw, 2) AS DECIMAL(10,2))
            END
        ),
        2
    ) AS average_price_usd
FROM books
GROUP BY year
ORDER BY year;
SELECT COUNT(*) FROM books;
SELECT COUNT(*) FROM books_summary;
SELECT * FROM books;
SELECT * FROM books_summary;
