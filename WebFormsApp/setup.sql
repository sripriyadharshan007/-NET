USE GameStore;
GO

-- Drop table if exists
IF OBJECT_ID('dbo.Games', 'U') IS NOT NULL
    DROP TABLE dbo.Games;
GO

-- Create table
CREATE TABLE Games (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Genre NVARCHAR(100),
    Price DECIMAL(18,2) NOT NULL,
    Discount INT DEFAULT 0,
    Rating FLOAT DEFAULT 4.5,
    ImageUrl NVARCHAR(500)
);
GO

-- Insert specific games requested for banner
INSERT INTO Games (Title, Genre, Price, Rating, ImageUrl) VALUES 
('Grand Theft Auto V', 'Open World', 29.99, 4.8, '/images/games/grand_theft_auto_v.jpg'),
('Cyberpunk 2077', 'Sci-Fi', 59.99, 4.5, '/images/games/cyberpunk_2077.jpg'),
('Spider-Man 2', 'Action', 69.99, 4.9, '/images/games/spider_man_2.jpg'),
('Red Dead Redemption 2', 'Open World', 59.99, 4.9, '/images/games/red_dead_redemption_2.jpg');
GO

-- Insert other games for categories
INSERT INTO Games (Title, Genre, Price, Rating, ImageUrl) VALUES 
('Apex Legends', 'Free to Play', 0.00, 4.6, '/images/games/apex_legends.jpg'),
('Valorant', 'Free to Play', 0.00, 4.3, '/images/games/valorant.jpg'),
('HADES II', 'Action', 29.99, 4.9, '/images/games/hades_ii.jpg'),
('Stardew Valley', 'RPG', 14.99, 4.8, '/images/games/stardew_valley.jpg'),
('Civilization VII', 'Strategy', 59.99, 4.4, '/images/games/civilization_vii.jpg'),
('Counter-Strike 2', 'Free to Play', 0.00, 4.2, '/images/games/counter_strike_2.jpg'),
('Hollow Knight', 'Action', 14.99, 4.9, '/images/games/hollow_knight.jpg'),
('Baldur''s Gate 3', 'RPG', 59.99, 4.9, '/images/games/baldurs_gate_3.jpg'),
('Forza Horizon 5', 'Racing', 59.99, 4.7, '/images/games/forza_horizon_5.jpg');
GO
