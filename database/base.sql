CREATE DATABASE BOOKS CHARACTER SET UTF8;
USE BOOKS;

CREATE TABLE CREATORS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    firstname VARCHAR(20),
    surname VARCHAR(20)
);

CREATE TABLE BOOKS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    creator INT,
    CONSTRAINT fk_user
    FOREIGN KEY (creator)
    REFERENCES CREATORS(id)
);

CREATE TABLE PAGE(
    id INT PRIMARY KEY AUTO_INCREMENT,
    page_num INT,
    book_id INT,
    CONSTRAINT fk_book_for_page
    FOREIGN KEY (book_id)
    REFERENCES BOOKS(id),
    UNIQUE(page_num, book_id)
);

CREATE TABLE GENRES(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genrename VARCHAR(20)
);

CREATE TABLE GENRE_BOOK(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genre INT,
    book INT,
    CONSTRAINT fk_genre
        FOREIGN KEY (genre)
        REFERENCES GENRES(id),
    CONSTRAINT fk_book_for_genre
        FOREIGN KEY (book)
        REFERENCES BOOKS(id)
);

INSERT INTO GENRES(genreName) VALUES 
    ('romance'),
    ('fantasy'),
    ('sci-fi'),
    ('mystery'),
    ('thriller'),
    ('horror'),
    ('historical fiction'),
    ('action'),
    ('adventure'),
    ('literary fiction'),
    ('comedy'),
    ('slice of life'),
    ('parody'),
    ('memoir'),
    ('biography'),
    ('self-help'),
    ('history'),
    ('true crime'),
    ('science & technology'),
    ('lyre'),
    ('narrative'),
    ('epic'),
    ('elegy'),
    ('ode'),
    ('satire'),
    ('dramatic monologue'),
    ('sonnet'),
    ('haiku'),
    ('ballad'),
    ('free verse'),
    ('blank verse'),
    ('villanelle'),
    ('limerick');

INSERT INTO CREATORS(firstname, surname) VALUES
('J.K.', 'Rowling'),
('J.R.R.', 'Tolkien'),
('George', 'Orwell'),
('Agatha', 'Christie'),
('Stephen', 'King'),
('Frank', 'Herbert'),
('Jane', 'Austen'),
('Dan', 'Brown'),
('Isaac', 'Asimov'),
('Ernest', 'Hemingway'),
('Mihály', 'Babits'),
('Sándor', 'Petőfi'),
('József', 'Attila'),
('William', 'Shakespeare'),
('Mary', 'Shelley');

INSERT INTO BOOKS(title, creator) VALUES
('Harry Potter és a bölcsek köve', 1),
('Harry Potter és a titkok kamrája', 1),
('A Gyűrűk Ura', 2),
('A hobbit', 2),
('1984', 3),
('Állatfarm', 3),
('Gyilkosság az Orient expresszen', 4),
('Tíz kicsi néger', 4),
('Az', 5),
('Ragyogás', 5),
('A Dűne', 6),
('Büszkeség és balítélet', 7),
('A Da Vinci-kód', 8),
('Alapítvány', 9),
('Az öreg halász és a tenger', 10),
('Jónás könyve', 11),
('János vitéz', 12),
('Óda', 13),
('Hamlet', 14),
('Frankenstein', 15);

INSERT INTO PAGE(page_num, book_id) VALUES
(1, 1),
(2, 1),
(3, 1),
(10, 1),
(50, 1),
(100, 1),
(1, 2),
(2, 2),
(25, 2),
(100, 2),
(1, 3),
(2, 3),
(3, 3),
(100, 3),
(200, 3),
(500, 3),
(1, 4),
(2, 4),
(50, 4),
(100, 4),
(1, 5),
(2, 5),
(10, 5),
(100, 5),
(200, 5),
(1, 6),
(20, 6),
(50, 6),
(1, 7),
(10, 7),
(100, 7),
(1, 8),
(25, 8),
(75, 8),
(1, 9),
(2, 9),
(100, 9),
(300, 9),
(1, 10),
(50, 10),
(150, 10),
(1, 11),
(2, 11),
(100, 11),
(250, 11),
(1, 12),
(20, 12),
(100, 12),
(1, 13),
(50, 13),
(100, 13),
(1, 14),
(50, 14),
(200, 14),
(1, 15),
(25, 15),
(100, 15),
(1, 16),
(2, 16),
(1, 17),
(2, 17),
(1, 18),
(1, 19),
(2, 19),
(1, 20),
(50, 20),
(100, 20);

INSERT INTO GENRE_BOOK(genre, book) VALUES
-- Harry Potter 1
(2, 1), (9, 1), (1, 1),

-- Harry Potter 2
(2, 2), (9, 2),

-- A Gyűrűk Ura
(2, 3), (9, 3), (22, 3),

-- A hobbit
(2, 4), (9, 4), (9, 4),

-- 1984
(2, 5), (10, 5), (25, 5),

-- Állatfarm
(2, 6), (25, 6), (10, 6),

-- Gyilkosság az Orient expresszen
(4, 7), (8, 7),

-- Tíz kicsi néger
(4, 8), (5, 8), (6, 8),

-- Az
(6, 9), (2, 9), (5, 9),

-- Ragyogás
(6, 10), (5, 10),

-- Dűne
(2, 11), (3, 11), (9, 11),

-- Büszkeség és balítélet
(1, 12), (10, 12), (11, 12),

-- Da Vinci-kód
(4, 13), (5, 13), (8, 13),

-- Alapítvány
(3, 14), (2, 14),

-- Az öreg halász és a tenger
(10, 15), (21, 15),

-- Jónás könyve
(21, 16), (25, 16),

-- János vitéz
(9, 17), (22, 17), (28, 17),

-- Óda
(23, 18), (27, 18),

-- Hamlet
(26, 19), (21, 19),

-- Frankenstein
(6, 20), (3, 20), (2, 20);
