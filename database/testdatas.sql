INSERT INTO USERS (email, userName, passwordHash, birth, primLang) VALUES
('frici@example.com', 'Frici', 'test_hash_001', '2008-05-14', 1),
('anna@example.com', 'InkDreamer', 'test_hash_002', '1999-11-23', 2),
('mark@example.com', 'NightReader', 'test_hash_003', '2010-08-02', 1),
('luna@example.com', 'LunaWrites', 'test_hash_004', '2004-02-17', 4);

INSERT INTO ART (audience, bookType, creator) VALUES
('young_adult', 'book', 1),
('adult', 'book', 2),
('young_adult', 'poem_cycle', 3),
('middle_grade', 'comic', 4),
('adult', 'book', 4);

INSERT INTO SET_GENRE (genre, art) VALUES
(2, 1),  -- Fantasy
(8, 1),  -- Action
(4, 2),  -- Mystery
(6, 2),  -- Horror
(30, 3), -- Free verse
(21, 3), -- Narrative
(9, 4),  -- Adventure
(11, 4), -- Comedy
(3, 5),  -- Sci-fi
(4, 5),  -- Mystery
(10, 5); -- Literary fiction

INSERT INTO ART_TRANSLATIONS (art, languageID, title, preview, isOriginal) VALUES
-- 1. mű: The Hollow Crown
(1, 1, 'Az üres korona',
 'Egy királyság, amelynek uralkodója eltűnt, és egy fiatal örökös, akinek nem kellene trónra lépnie.',
 FALSE),
(1, 2, 'The Hollow Crown',
 'A kingdom without a ruler, and a young heir who was never meant to take the throne.',
 TRUE),

-- 2. mű: Beneath the Ashes
(2, 2, 'Beneath the Ashes',
 'A detective returns to a town where every fire hides a secret.',
 TRUE),
(2, 1, 'A hamu alatt',
 'Egy nyomozó visszatér a városba, ahol minden tűz egy titkot rejt.',
 FALSE),

-- 3. mű: Ki(ny)írt titkok
(3, 1, 'Ki(ny)írt titkok',
 'Versek arról, amit kimondunk, elhallgatunk, és amit végül papírra vetünk.',
 TRUE),

-- 4. mű: The Adventures of Moth
(4, 2, 'The Adventures of Moth',
 'A tiny moth with a giant appetite for adventure.',
 TRUE),

-- 5. mű: Silent Echoes
(5, 4, 'Échos silencieux',
 'Une histoire de souvenirs, de secrets et de voix oubliées.',
 TRUE);


INSERT INTO CHAPTERS (title, serialNumber, translation) VALUES
-- 1. mű - magyar
('A trón árnyéka', 1, 1),
('A névtelen örökös', 2, 1),

-- 1. mű - angol
('Shadow of the Throne', 1, 2),
('The Nameless Heir', 2, 2),

-- 2. mű - angol
('The First Fire', 1, 3),
('Cold Ash', 2, 3),

-- 2. mű - magyar
('Az első tűz', 1, 4),
('Hideg hamu', 2, 4),

-- 3. mű - versciklus
('Nyitány', 1, 5),
('A csend', 2, 5),
('Vallomás', 3, 5),
('Utóirat', 4, 5),

-- 4. mű - képregény
('The Beginning', 1, 6),
('Into the Woods', 2, 6),

-- 5. mű
('Le premier silence', 1, 7),
('Les voix', 2, 7);


INSERT INTO PAGE (content, contentType, serialNumber, chapter) VALUES

-- 1. fejezet: A trón árnyéka
('A kastély tornyai a ködben úgy meredtek az égre, mintha maguk is elfelejtették volna, ki uralkodik felettük.', 'text', 1, 1),
('A király három hete eltűnt. A trónteremben azóta senki sem ült a helyére.', 'text', 2, 1),

-- 2. fejezet: A névtelen örökös
('Az ajtó mögött egyetlen levél feküdt. A pecsétet valaki már feltörte.', 'text', 1, 2),

-- 3. fejezet: Shadow of the Throne
('The castle towers stood above the fog, as if they too had forgotten who ruled them.', 'text', 1, 3),
('The king had been missing for three weeks. Nobody had dared to sit on his throne.', 'text', 2, 3),

-- 4. fejezet: The Nameless Heir
('There was a letter behind the door. Someone had already broken the seal.', 'text', 1, 4),

-- 5. fejezet: The First Fire
('The fire started at midnight. By dawn, the old library was nothing but ash.', 'text', 1, 5),
('Detective Rowan found a single footprint beneath the window.', 'text', 2, 5),

-- 6. fejezet: Cold Ash
('Nothing remained but the smell of smoke and a name carved into the wall.', 'text', 1, 6),

-- 7. fejezet: Az első tűz
('Éjfélkor kezdődött a tűz. Hajnalra a régi könyvtárból csak hamu maradt.', 'text', 1, 7),

-- 8. fejezet: Hideg hamu
('A falon egyetlen név maradt, mélyen a vakolatba karcolva.', 'text', 1, 8),

-- 9. fejezet: Nyitány
('Valahol bennem\nelkezdődött a zaj.', 'text', 1, 9),

-- 10. fejezet: A csend
('A csend nem üres.\nCsak tele van azzal,\namit nem mondtam ki.', 'text', 1, 10),

-- 11. fejezet: Vallomás
('Papírra írtam mindent,\nmajd a papírt hibáztattam,\namiért elolvasható lett.', 'text', 1, 11),

-- 12. fejezet: Utóirat
('Ha megtaláltad,\nakkor már nem titok.', 'text', 1, 12),

-- 13. fejezet: The Beginning
(NULL, 'img', 1, 13),

-- 14. fejezet: Into the Woods
(NULL, 'img', 1, 14),

-- 15. fejezet: Le premier silence
('Il y avait un silence que personne ne savait nommer.', 'text', 1, 15),

-- 16. fejezet: Les voix
('Les voix du passé ne disparaissent jamais vraiment.', 'text', 1, 16);
