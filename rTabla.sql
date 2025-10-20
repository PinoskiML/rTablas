
CREATE TABLE personajes_comic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    especie VARCHAR(50),
    frase_favorita VARCHAR(255),
    autor_id INT -- Added for relationship
);

CREATE TABLE autores_comic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE,
    pais_id INT, -- Added for relationship
    alta_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modificacion_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE paises (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_pais VARCHAR(50) NOT NULL,
    capital VARCHAR(50) NOT NULL,
    pib_per_capita DECIMAL(10, 2)
);

ALTER TABLE personajes_comic 
ADD CONSTRAINT fk_personaje_autor 
FOREIGN KEY (autor_id) REFERENCES autores_comic(id);

ALTER TABLE autores_comic 
ADD CONSTRAINT fk_autor_pais 
FOREIGN KEY (pais_id) REFERENCES paises(id);

INSERT INTO paises (id, nombre_pais, capital, pib_per_capita) VALUES
(1, 'Reino Unido', 'Londres', 46510.28),
(2, 'Luxemburgo', 'Luxemburgo', 115873.60),
(3, 'Suiza', 'Berna', NULL),
(4, 'Noruega', 'Oslo', 82244.10),
(5, 'Estados Unidos', 'Washington D.C.', 69287.50);

INSERT INTO autores_comic (id, nombre, apellido, fecha_nacimiento, pais_id, alta_registro, modificacion_registro) VALUES
(1, 'Stan', 'Lee (Stanley Lieber)', '1922-12-28', 5, '2023-07-10 15:30:00', '2023-07-10 15:35:00'),
(2, 'Jack', 'Kirby', '1917-08-28', 5, '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(3, 'Alan', 'Moore', '1953-11-18', 1, '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(4, 'Frank', 'Miller', '1957-01-27', 5, '2023-07-10 15:30:00', '2023-07-10 15:30:00'),
(5, 'Neil', 'Gaiman', '1960-11-10', 1, '2023-07-10 15:30:00', '2023-07-10 15:30:00');

INSERT INTO personajes_comic (id, nombre, especie, frase_favorita, autor_id) VALUES 
(1, 'Spider-Man', 'Humano mutado', 'Un gran poder conlleva una gran responsabilidad', 1),
(2, 'Superman', 'Kryptoniano', 'Es un trabajo para Superman', 2),
(4, 'Wonder Woman', 'Amazona', 'Por el poder de la verdad', 3),
(5, 'Batman', 'Humano con tecnología', 'Yo soy Batman', 4),
(6, 'Sandman', 'Entidad cósmica', 'What power would hell have if those imprisoned were not able to dream of heaven?', 5);


SELECT 
    a.nombre AS author_first_name, 
    a.apellido AS author_last_name, 
    p.nombre_pais AS country_of_birth, 
    pc.nombre AS character_name,
    pc.especie AS character_species
FROM 
    autores_comic a
JOIN 
    paises p ON a.pais_id = p.id
JOIN 
    personajes_comic pc ON pc.autor_id = a.id
ORDER BY 
    p.nombre_pais, a.nombre;

SELECT 
    pc.nombre AS character_name, 
    CONCAT(a.nombre, ' ', a.apellido) AS creator,
    p.nombre_pais AS country
FROM 
    personajes_comic pc
JOIN 
    autores_comic a ON pc.autor_id = a.id
JOIN 
    paises p ON a.pais_id = p.id
WHERE 
    p.nombre_pais = 'Estados Unidos';

SELECT 
    p.nombre_pais AS country,
    COUNT(pc.id) AS characters_created,
    GROUP_CONCAT(pc.nombre SEPARATOR ', ') AS character_list
FROM 
    paises p
JOIN 
    autores_comic a ON p.id = a.pais_id
JOIN 
    personajes_comic pc ON a.id = pc.autor_id
GROUP BY 
    p.nombre_pais
ORDER BY 
    characters_created DESC;

SELECT 
    CONCAT(a.nombre, ' ', a.apellido) AS author,
    p.nombre_pais AS birthplace,
    pc.nombre AS character_created
FROM 
    autores_comic a
JOIN 
    paises p ON a.pais_id = p.id
JOIN 
    personajes_comic pc ON pc.autor_id = a.id
ORDER BY 
    a.apellido, pc.nombre;