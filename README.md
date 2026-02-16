# Adalab-proyecto-da-promo-63-modulo-2-personalproject
Personal Project M2
https://github.com/Adalab/bda-modulo-2-evaluacion-final-kamushysik-boop.git

Proyecto: Integración de APIs y Consultas en MySQL - Modulo 2
📝 Descripción
Este proyecto consiste en la extracción de datos desde fuentes externas (archivos APIs) para su posterior carga, limpieza y análisis en una base de datos relacional MySQL. El objetivo principal es demostrar la capacidad de conectar diferentes herramientas del ecosistema de datos (Python, Pandas y SQL) para responder a preguntas de negocio.

🛠️ Tecnologías utilizadas
Python: Para la lógica de extracción y transformación.

Pandas: Para la manipulación de DataFrames y limpieza de datos.

MySQL: Como sistema de gestión de bases de datos para el almacenamiento y consultas.

Git/GitHub: Para el control de versiones del repositorio.

📊 Estructura de la Base de Datos
El proyecto utiliza un esquema relacional que incluye tablas de Peliculas de API y un sistema de gestión de películas (estilo Sakila).

Tablas principales: film, actor, category, customer, rental.

Relaciones: Se han implementado INNER JOINs para conectar películas con sus categorías y actores.

🔍 Consultas Realizadas
Se han desarrollado una serie de consultas SQL para extraer información clave, aplicando conceptos avanzados como:


Filtrado y Rangos: Uso de WHERE, BETWEEN, IN, LIKE para segmentar datos por año o clasificación.


Agregaciones: Uso de COUNT y AVG junto con GROUP BY para obtener métricas como el promedio de duración por categoría.


Uniones de Tablas: Implementación de INNER JOIN para cruzar información de alquileres y clientes.

Ejemplo de Consulta Destacada
SQL
-- Encuentra la cantidad total de películas alquiladas por categoría y muestra el nombre de la categoría junto con el recuento de alquileres.
SELECT c.name AS categoria, COUNT(r.rental_id) AS total_alquileres
FROM category AS c
INNER JOIN film_category AS fc 
USING (category_id)
INNER JOIN inventory AS i 
USING (film_id)
INNER JOIN rental AS r 
USING(inventory_id)
GROUP BY c.name;

🚀 Cómo ejecutar el proyecto
Clonar el repositorio:

Bash
git clone <https://github.com/Adalab/bda-modulo-2-evaluacion-final-kamushysik-boop.git>
Configurar la base de datos: Importar el archivo .sql proporcionado en MySQL Workbench para crear las tablas.

Ejecutar el script de Python: Correr los notebooks o archivos .py para cargar los datos de la API a la base de datos local.

📌 Conclusiones
A través de este ejercicio se ha logrado:

Automatizar la carga de datos desde fuentes externas a SQL.

Dominar la lógica de agrupación y resumen de datos (agregación vs. desagregación).

Resolver problemas comunes de Git como la re-vinculación de repositorios locales.