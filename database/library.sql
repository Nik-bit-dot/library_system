SELECT 'authors' AS таблица, COUNT(*) AS количество FROM authors
UNION ALL
SELECT 'books', COUNT(*) FROM books
UNION ALL
SELECT 'readers', COUNT(*) FROM readers
UNION ALL
SELECT 'loans', COUNT(*) FROM loans;