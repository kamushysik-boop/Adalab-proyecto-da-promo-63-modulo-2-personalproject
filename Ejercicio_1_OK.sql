CREATE DATABASE IF NOT EXISTS adalab_movies;
USE adalab_movies;

CREATE TABLE IF NOT EXISTS peliculas (
    id_pelicula INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255),
    lanzamiento INT,
    duracion INT,
    genero VARCHAR(100),
    adulto VARCHAR(5)
);


-- ¿Cuántas películas tienen una duración superior a 120 minutos?

SELECT COUNT(*) AS pelis_dos_horas
FROM peliculas 
WHERE duracion > 120;

-- ¿Cuántas películas tienen contenido adulto?

SELECT COUNT(*) AS total_adultos
FROM peliculas
WHERE adulto = 'si';

-- ¿Cuál es la película más antigua registrada en la base de datos?

SELECT titulo, lanzamiento
FROM peliculas
ORDER BY lanzamiento ASC
LIMIT 1;

-- Muestra el promedio de duración de las películas agrupado por género.

SELECT genero, AVG(duracion) AS promedio_duracion
FROM peliculas
GROUP BY genero;

-- ¿Cuántas películas por año se han registrado en la base de datos? Ordena de mayor a menor.

SELECT lanzamiento AS año, COUNT(*) AS cantidad_peliculas
FROM peliculas
GROUP BY lanzamiento
ORDER BY cantidad_peliculas DESC;

-- ¿Cuál es el año con más películas en la base de datos

SELECT lanzamiento AS año_record, COUNT(*) AS cantidad
FROM peliculas
GROUP BY lanzamiento
ORDER BY cantidad DESC
LIMIT 1;

-- Obtén un listado de todos los géneros y cuántas películas corresponden a cada uno.

SELECT genero, COUNT(*) AS total_peliculas
FROM peliculas
GROUP BY genero;

-- Muestra todas las películas cuyo título contenga la palabra "Godfather"

SELECT * FROM peliculas
WHERE titulo LIKE '%Godfather%';




