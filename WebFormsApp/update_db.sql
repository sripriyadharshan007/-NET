USE GameStore;
UPDATE Games SET Price = 59.99;
UPDATE Games SET Price = 69.99 WHERE Title LIKE '%Grand Theft Auto VI%' OR Title LIKE '%Spider-Man 2%' OR Title LIKE '%Starfield%' OR Title LIKE '%God of War Ragnarok%' OR Title LIKE '%Final Fantasy XVI%' OR Title LIKE '%Tekken 8%' OR Title LIKE '%EA FC 25%' OR Title LIKE '%Call of Duty%';
UPDATE Games SET Price = 0.00 WHERE Title LIKE '%Apex Legends%' OR Title LIKE '%Valorant%' OR Title LIKE '%Overwatch 2%' OR Title LIKE '%Counter-Strike 2%' OR Title LIKE '%Destiny 2%';
UPDATE Games SET Price = 39.99 WHERE Title LIKE '%Horizon Zero Dawn%' OR Title LIKE '%Fallout 4%' OR Title LIKE '%The Witcher 3%' OR Title LIKE '%Batman Arkham%';
IF NOT EXISTS (SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'GameReviews')
BEGIN
    CREATE TABLE GameReviews (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        GameId INT NOT NULL FOREIGN KEY REFERENCES Games(Id),
        Username NVARCHAR(100) NOT NULL,
        Rating INT NOT NULL CHECK (Rating >= 1 AND Rating <= 5),
        CommentText NVARCHAR(MAX) NOT NULL,
        CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
    )
END
