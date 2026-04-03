USE GameStore;
GO

-- Reduce the catalog to exactly 70 games to ensure quality and consistency.
-- We keep the first 70 games by ID as they often contain the most popular titles.

DELETE FROM Games 
WHERE Id NOT IN (
    SELECT TOP 70 Id 
    FROM Games 
    ORDER BY Id ASC
);

PRINT 'Catalog reduced to 70 games successfully.';
GO
