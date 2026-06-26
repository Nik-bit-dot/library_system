
-- 1. Таблица авторов
CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birth_date DATE,
    country VARCHAR(50)
);

-- 2. Таблица книг
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER REFERENCES authors(id) ON DELETE CASCADE,
    published_year INTEGER,
    isbn VARCHAR(20) UNIQUE,
    pages INTEGER,
    available BOOLEAN DEFAULT TRUE
);

-- 3. Таблица читателей
CREATE TABLE readers (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    registered_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- 4. Таблица выдач книг (связывает книги и читателей)
CREATE TABLE loans (
    id SERIAL PRIMARY KEY,
    book_id INTEGER REFERENCES books(id) ON DELETE CASCADE,
    reader_id INTEGER REFERENCES readers(id) ON DELETE CASCADE,
    loan_date DATE NOT NULL DEFAULT CURRENT_DATE,
    return_date DATE,
    due_date DATE NOT NULL
);

-- 5. Индексы для ускорения поиска
CREATE INDEX idx_books_author ON books(author_id);
CREATE INDEX idx_loans_book ON loans(book_id);
CREATE INDEX idx_loans_reader ON loans(reader_id);
CREATE INDEX idx_loans_return ON loans(return_date);

