CREATE DATABASE BOOKBITE CHARACTER SET UTF8;
USE BOOKBITE;

CREATE TABLE GENRES(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genreName VARCHAR(30)
);

CREATE TABLE LANGUAGES(
    id INT PRIMARY KEY AUTO_INCREMENT,
    languageName VARCHAR(30),
    languageCode CHAR(2) UNIQUE NOT NULL
);

CREATE TABLE USERS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) UNIQUE,
    userName VARCHAR(50),
    passwordHash VARCHAR(255),
    img MEDIUMBLOB,
    birth DATE,
    primLang INT,
        CONSTRAINT fk_lang 
        FOREIGN KEY (primLang)
        REFERENCES LANGUAGES(id)
);

CREATE TABLE ART(
    id INT PRIMARY KEY AUTO_INCREMENT,
    audience ENUM('children_book', 'middle_grade', 'young_adult', 'adult'),
    bookType ENUM('book', 'poem_cycle', 'comic'),
    creator INT,
        CONSTRAINT fk_User
        FOREIGN KEY (creator)
        REFERENCES USERS(id)
);

CREATE TABLE SET_GENRE(
    id INT PRIMARY KEY AUTO_INCREMENT,
    genre INT,
        CONSTRAINT fk_genre
        FOREIGN KEY (genre)
        REFERENCES GENRES(id),
    art INT,
        CONSTRAINT fk_art
        FOREIGN KEY (art)
        REFERENCES ART(id),
    UNIQUE (genre, art) -- Nem lehet kétszer egy műhöz rendelni a műfajt
);

CREATE TABLE ART_TRANSLATIONS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    art INT NOT NULL,
    languageID INT NOT NULL,
    title VARCHAR(60) NOT NULL,
    preview TEXT,
    isOriginal BOOLEAN DEFAULT FALSE,

    CONSTRAINT fk_translation_art
        FOREIGN KEY (art)
        REFERENCES ART(id),

    CONSTRAINT fk_translation_language
        FOREIGN KEY (languageID)
        REFERENCES LANGUAGES(id),

    UNIQUE (art, languageID) -- egy műhöz egy fordítás egyszer köthető
);

CREATE TABLE CHAPTERS(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(60),
    serialNumber SMALLINT,
    translation INT NOT NULL,

    CONSTRAINT fk_chapter_translation
        FOREIGN KEY (translation)
        REFERENCES ART_TRANSLATIONS(id),
    UNIQUE (translation, serialNumber) -- egy fordításban nem lehet kétszer ugyanaz a fejezet
);

CREATE TABLE PAGE(
    id INT PRIMARY KEY AUTO_INCREMENT,
    content MEDIUMBLOB,
    contentType ENUM('img', 'text'),
    serialNumber SMALLINT,
    chapter INT,

    CONSTRAINT fk_page_chapter
        FOREIGN KEY (chapter)
        REFERENCES CHAPTERS(id)
);
