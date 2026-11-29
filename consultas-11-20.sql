USE [steam];
GO

-- 11. Juegos de la saga Final Fantasy
SELECT Nombre
FROM dbo.juegos
WHERE Nombre LIKE '%Final Fantasy%';

-- 12. Juegos de deportes en los que hayan trabajado más de 3 desarrolladores
-- (Comprueba si la columna en dbo.juegos se llama DeveloperCount)
SELECT Nombre, Genre, DeveloperCount
FROM dbo.juegos
WHERE Genre LIKE '%Sports%'
  AND TRY_CAST(DeveloperCount AS INT) > 3;

-- 13. Cuántos juegos hay asociados a cada categoría
-- (Comprueba si la columna en dbo.juegos se llama Category)
SELECT 
    LTRIM(RTRIM(Category)) AS Categoria,
    COUNT(*) AS TotalJuegos
FROM dbo.juegos
WHERE Category IS NOT NULL AND LTRIM(RTRIM(Category)) <> ''
GROUP BY LTRIM(RTRIM(Category))
ORDER BY TotalJuegos DESC;

-- 14. Cuántos juegos se han sacado cada año
SELECT 
    TRY_CAST(ReleaseDate AS INT) AS Anio,
    COUNT(*) AS TotalJuegos
FROM dbo.juegos
WHERE TRY_CAST(ReleaseDate AS INT) IS NOT NULL
GROUP BY TRY_CAST(ReleaseDate AS INT)
ORDER BY Anio ASC;

-- 15. Años en los que la media de puntuación esté entre 6 y 8
-- (Si Metacritic está en escala 0-100 en vuestra tabla, cambia BETWEEN 6 AND 8 por BETWEEN 60 AND 80)
SELECT 
    TRY_CAST(ReleaseDate AS INT) AS Anio,
    ROUND(AVG(CAST(Metacritic AS FLOAT)), 2) AS MediaPuntuacion
FROM dbo.juegos
WHERE TRY_CAST(ReleaseDate AS INT) IS NOT NULL
  AND Metacritic IS NOT NULL
  AND Metacritic > 0
GROUP BY TRY_CAST(ReleaseDate AS INT)
HAVING AVG(CAST(Metacritic AS FLOAT)) BETWEEN 6 AND 8
ORDER BY Anio ASC;

-- 16. Máxima, mínima y puntuación media por género
SELECT 
    LTRIM(RTRIM(Genre)) AS Genero,
    MAX(Metacritic) AS PuntuacionMaxima,
    MIN(Metacritic) AS PuntuacionMinima,
    ROUND(AVG(CAST(Metacritic AS FLOAT)), 2) AS PuntuacionMedia
FROM dbo.juegos
WHERE Genre IS NOT NULL 
  AND LTRIM(RTRIM(Genre)) <> ''
  AND Metacritic IS NOT NULL
  AND Metacritic > 0
GROUP BY LTRIM(RTRIM(Genre))
ORDER BY PuntuacionMedia DESC;

-- 17. Con LIMIT (TOP 10 en SQL Server), top 10 de juegos con mayor puntuación de 2012
SELECT TOP 10
    Nombre,
    ReleaseDate,
    Metacritic
FROM dbo.juegos
WHERE TRY_CAST(ReleaseDate AS INT) = 2012
  AND Metacritic IS NOT NULL
ORDER BY Metacritic DESC;

-- 18. Con LIMIT (TOP 10 en SQL Server), top 10 de juegos más nuevos de género single player
-- (Si "Single-player" está en Category en lugar de Genre, cambia Genre por Category)
SELECT TOP 10
    Nombre,
    Genre,
    ReleaseDate
FROM dbo.juegos
WHERE (Genre LIKE '%Single-player%' OR Genre LIKE '%Single player%')
  AND TRY_CAST(ReleaseDate AS INT) IS NOT NULL
ORDER BY TRY_CAST(ReleaseDate AS INT) DESC;

-- 19. Media de nota de los juegos para mayores de 18 años
-- (Comprueba si la columna de edad se llama RequiredAge)
SELECT 
    ROUND(AVG(CAST(Metacritic AS FLOAT)), 2) AS MediaNotaMayores18
FROM dbo.juegos
WHERE TRY_CAST(RequiredAge AS INT) >= 18
  AND Metacritic IS NOT NULL
  AND Metacritic > 0;

-- 20. Cuántos juegos hay asociados a cada tipo (mayor de 18, de 17...)
SELECT 
    TRY_CAST(RequiredAge AS INT) AS EdadMinima,
    COUNT(*) AS TotalJuegos
FROM dbo.juegos
WHERE TRY_CAST(RequiredAge AS INT) IS NOT NULL
GROUP BY TRY_CAST(RequiredAge AS INT)
ORDER BY EdadMinima DESC;