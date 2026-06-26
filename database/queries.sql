-- 1. Все книги с авторами
SELECT 
    b.title AS "Название книги",
    a.name AS "Автор",
    b.published_year AS "Год",
    b.pages AS "Страниц",
    CASE 
        WHEN b.available THEN '✅ В наличии'
        ELSE '❌ Выдана'
    END AS "Статус"
FROM books b
INNER JOIN authors a ON b.author_id = a.id
ORDER BY a.name, b.published_year;
-- 2. Книги у читателей
SELECT 
    b.title AS "Книга",
    r.name AS "Читатель",
    r.email AS "Email читателя",
    l.loan_date AS "Выдана",
    l.due_date AS "Вернуть до"
FROM loans l
INNER JOIN books b ON l.book_id = b.id
INNER JOIN readers r ON l.reader_id = r.id
WHERE l.return_date IS NULL
ORDER BY l.due_date;
-- 3. Просроченные книги
SELECT 
    r.name AS "Читатель",
    b.title AS "Книга",
    l.due_date AS "Срок возврата",
    CURRENT_DATE - l.due_date AS "Просрочка (дней)"
FROM loans l
INNER JOIN readers r ON l.reader_id = r.id
INNER JOIN books b ON l.book_id = b.id
WHERE l.return_date IS NULL 
  AND l.due_date < CURRENT_DATE
ORDER BY "Просрочка (дней)" DESC;
-- 4. Статистика по авторам
SELECT 
    a.name AS "Автор",
    a.country AS "Страна",
    COUNT(b.id) AS "Книг в библиотеке",
    SUM(b.pages) AS "Всего страниц",
    ROUND(AVG(b.pages), 0) AS "Среднее страниц",
    MIN(b.published_year) AS "Первая книга",
    MAX(b.published_year) AS "Последняя книга"
FROM authors a
LEFT JOIN books b ON a.id = b.author_id
GROUP BY a.id, a.name, a.country
ORDER BY COUNT(b.id) DESC;
-- 5.  Авторы с >1 книгой
SELECT 
    a.name AS "Автор",
    COUNT(b.id) AS "Количество книг"
FROM authors a
INNER JOIN books b ON a.id = b.author_id
GROUP BY a.id, a.name
HAVING COUNT(b.id) > 1
ORDER BY COUNT(b.id) DESC;
-- 6. Топ-3 популярных авторов
SELECT 
    a.name AS "Автор",
    COUNT(l.id) AS "Количество выдач"
FROM authors a
INNER JOIN books b ON a.id = b.author_id
INNER JOIN loans l ON b.id = l.book_id
GROUP BY a.id, a.name
ORDER BY COUNT(l.id) DESC
LIMIT 3;
-- 7. Книги толще среднего
SELECT 
    title AS "Книга",
    pages AS "Страниц",
    (SELECT ROUND(AVG(pages), 0) FROM books) AS "Среднее"
FROM books
WHERE pages > (SELECT AVG(pages) FROM books)
ORDER BY pages DESC;
-- 8. Рейтинг книг по объёму
SELECT 
    title AS "Книга",
    pages AS "Страниц",
    RANK() OVER (ORDER BY pages DESC) AS "Рейтинг по объёму",
    DENSE_RANK() OVER (ORDER BY pages DESC) AS "Плотный рейтинг"
FROM books;
-- 9. Авторы + читатели
SELECT name AS "Имя", 'Автор' AS "Роль" FROM authors WHERE country = 'Россия'
UNION ALL
SELECT name, 'Читатель' FROM readers WHERE email LIKE '%@mail.ru'
ORDER BY "Роль", "Имя";
-- 10. Выдача книги 
BEGIN;
UPDATE books 
SET available = FALSE 
WHERE id = 4 AND available = TRUE;
INSERT INTO loans (book_id, reader_id, loan_date, due_date)
VALUES (4, 3, CURRENT_DATE, CURRENT_DATE + INTERVAL '14 days');
COMMIT;
