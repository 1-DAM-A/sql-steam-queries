
-- 21. Años en los que haya menos de 300 juegos
SELECT 
    [ReleaseDate] AS Anio,
    COUNT(*) AS TotalJuegos
FROM [dbo].[juegos]
GROUP BY [ReleaseDate]
HAVING COUNT(*) < 300
ORDER BY [ReleaseDate];
GO

-- 22. Juegos para Mac pero no para Windows
SELECT *
FROM [dbo].[juegos]
WHERE [PlatformMac] = 'True'
  AND [PlatformWindows] = 'False';
GO

-- 23. Juegos cuyo precio final sea mayor que el inicial
SELECT *
FROM [dbo].[juegos]
WHERE [PriceFinal] > [PriceInitial];
GO

-- 24. Juegos que no estén valorados en dólares
SELECT *
FROM [dbo].[juegos]
WHERE [PriceCurrency] <> 'USD';
GO

-- 25. Juegos con nota mayor que 0 pero que hayan suspendido
SELECT *
FROM [dbo].[juegos]
WHERE [Metacritic] > 0
  AND [Metacritic] < 50;
GO

-- 26. Top 15 de juegos con mayor número de DLC
SELECT TOP 15 *
FROM [dbo].[juegos]
ORDER BY [DLCCount] DESC;
GO

-- 27. Información de los juegos que solo se pueden jugar en inglés
SELECT *
FROM [dbo].[juegos]
WHERE LTRIM(RTRIM([SupportedLanguages])) = 'English';
GO

-- 28. Nombre en minúscula y web en mayúscula de los juegos de acción o casuales
SELECT 
    LOWER([Nombre]) AS NombreMinuscula,
    UPPER([Website]) AS WebMayuscula
FROM [dbo].[juegos]
WHERE [Genre] LIKE '%Action%'
   OR [Genre] LIKE '%Actio%'
   OR [Genre] LIKE '%Casual%';
GO

-- 29. Juego indie con mayor nota
SELECT TOP 1 *
FROM [dbo].[juegos]
WHERE [Genre] LIKE '%Indie%'
  AND [Metacritic] > 0
ORDER BY [Metacritic] DESC;
GO

-- 30. Juego indie con menor nota
SELECT TOP 1 *
FROM [dbo].[juegos]
WHERE [Genre] LIKE '%Indie%'
  AND [Metacritic] > 0
ORDER BY [Metacritic] ASC;
GO