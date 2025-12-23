--1--
CREATE TABLE developers (
id SERIAL PRIMARY KEY,
company_name VARCHAR(100) NOT NULL,
country VARCHAR(20),
founded_year INT
);

CREATE TABLE games(
id SERIAL PRIMARY KEY,
title VARCHAR(100) NOT NULL,
price NUMERIC,
release_date DATE,
rating NUMERIC,
developer_id INT,
CONSTRAINT fk_developer
FOREIGN KEY (developer_id)
REFERENCES developers(id)
ON DELETE CASCADE
);

CREATE TABLE genres(
id SERIAL PRIMARY KEY,
name VARCHAR(100) NOT NULL,
description TEXT
);

CREATE TABLE game_genres(
id SERIAL PRIMARY KEY,
game_id INT,
genre_id INT,
CONSTRAINT fk_game
FOREIGN KEY (game_id)
REFERENCES games(id),
CONSTRAINT fk_genre
FOREIGN KEY (genre_id)
REFERENCES genres(id)
ON DELETE CASCADE
);
--2.1--
INSERT INTO developers (company_name, country, founded_year) VALUES
('CD Projekt Red', 'Poland', 2002),
('Rockstar Games', 'USA', 1998),
('Bethesda', 'USA', 1986),
('Ubisoft', 'France', 1986),
('Valve', 'USA', 1996);
--2.2--
INSERT INTO genres (name, description) VALUES
('RPG', 'Role Playing Game'),
('Open World', 'Open-ended world gameplay'),
('Horror', 'Scary games'),
('FPS', 'First Person Shooter'),
('Sports', 'Sports simulation games');
--2.3--
INSERT INTO games (title, price, release_date, rating, developer_id) VALUES
('The Witcher 3', 799.99, '2015-05-19', 9.5, 1),
('Cyberpunk 2077', 699.99, '2020-12-10', 8.5, 1),
('GTA V', 599.99, '2013-09-17', 9.7, 2),
('Red Dead Redemption 2', 899.99, '2018-10-26', 9.8, 2),
('Skyrim', 499.99, '2011-11-11', 9.4, 3),
('Fallout 4', 399.99, '2015-11-10', 8.8, 3),
('Assassin’s Creed Valhalla', 649.99, '2020-11-10', 8.3, 4),
('Far Cry 6', 599.99, '2021-10-07', 7.9, 4),
('Half-Life 2', 299.99, '2004-11-16', 9.6, 5),
('Counter-Strike 2', 0.00, '2023-09-27', 9.0, 5);
--2.4--
INSERT INTO game_genres (game_id, genre_id) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 2),
(3, 2),
(4, 2),
(5, 1),
(5, 2),
(6, 1),
(7, 1),
(7, 2),
(8, 4),
(9, 4),
(10, 4);
--3.1--
UPDATE games
set price = price * 0.90;
--3.2--
UPDATE games
set rating = 9.0
WHERE title ='Cyberpunk 2077';
--3.3--
DELETE FROM game_genres
WHERE game_id = 9;

DELETE FROM games
WHERE id = 9;
--4.1--
SELECT
g.title AS oyun_adi,
g.price AS fiyat,
d.company_name AS gelistirici
FROM games g
JOIN developers d ON g.developer_id = d.id;
--4.2--
SELECT
g.title AS oyun_adi,
g.rating AS puan
FROM games g 
JOIN game_genres gg ON g.id= gg.game_id
JOIN genres gr ON gg.genre_id = gr.id
WHERE gr.name = 'RPG';
--4.3--
SELECT
title AS oyun_adi,
price AS fiyat
FROM games WHERE price >500
ORDER BY price DESC;
--4.4--
SELECT
title AS oyun_adi
FROM games 
WHERE title LIKE '%war%'

