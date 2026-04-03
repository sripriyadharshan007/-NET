USE GameStore;
GO
TRUNCATE TABLE Library;
DELETE FROM Games;
DBCC CHECKIDENT ('Games', RESEED, 0);
GO

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of War', N'Action / Adventure', 35.22, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Scrolls II', N'Action / Adventure', 68.32, 0, 3.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Scrolls%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Red Dead Spider-Man', N'Action / Adventure', 53.02, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Red%20Dead%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Scrolls 6', N'Action / Adventure', 48.45, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Scrolls%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Marvel''s Eternal', N'Action / Adventure', 50.31, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Marvel's%20Eternal&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Inquisition 13', N'Action / Adventure', 37.56, 0, 4.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Inquisition%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mass Wars 3', N'Action / Adventure', 63.97, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Mass%20Wars%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Uncharted Ring II', N'Action / Adventure', 63.95, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Uncharted%20Ring%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Assassin''s Awakening', N'Action / Adventure', 65.1, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Assassin's%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Awakening', N'Action / Adventure', 67.31, 0, 4.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Uncharted Auto 6', N'Action / Adventure', 66.34, 0, 3.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Uncharted%20Auto%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Uncharted Eternal', N'Action / Adventure', 51.08, 0, 3.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Uncharted%20Eternal&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Effect', N'Action / Adventure', 66.43, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20Effect&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Star Auto 1', N'Action / Adventure', 62.85, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Star%20Auto%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Inquisition II', N'Action / Adventure', 48.56, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Inquisition%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Call of Legacy', N'Action / Adventure', 67.77, 0, 4.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Call%20of%20Legacy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Star Origins', N'Action / Adventure', 55.77, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Star%20Origins&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Zero Dawn', N'Action / Adventure', 39.6, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Zero%20Dawn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Destiny Legends', N'Action / Adventure', 39.11, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Destiny%20Legends&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Silent Fantasy', N'Action / Adventure', 48.4, 0, 4.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Silent%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Hill', N'Action / Adventure', 63.32, 0, 4.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Hill&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Grand Theft Spider-Man', N'Action / Adventure', 51.99, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Grand%20Theft%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Grand Theft Ring', N'Action / Adventure', 41.31, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Grand%20Theft%20Ring&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Assassin''s Duty', N'Action / Adventure', 39.07, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Assassin's%20Duty&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Wars 6', N'Action / Adventure', 50.04, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Wars%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Legends II', N'Action / Adventure', 46.98, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Legends%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Rebirth', N'Action / Adventure', 45.08, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Rebirth&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Resident Protocol', N'Action / Adventure', 46.23, 0, 4.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Resident%20Protocol&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'God of Awakening 12', N'Action / Adventure', 51.95, 0, 4.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=God%20of%20Awakening%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Destiny War 3', N'Action / Adventure', 54.03, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Destiny%20War%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Red Dead Legends II', N'Action / Adventure', 44.43, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Red%20Dead%20Legends%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Horizon Zero Dawn 6', N'Action / Adventure', 53.51, 0, 4.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Horizon%20Zero%20Dawn%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Elder Fantasy 6', N'Action / Adventure', 51.67, 0, 4.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=The%20Elder%20Fantasy%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Duty', N'Action / Adventure', 57.69, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Duty&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cyber Duty 8', N'Action / Adventure', 45.55, 0, 4.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Cyber%20Duty%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Hill', N'Action / Adventure', 68.53, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Hill&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo War', N'Action / Adventure', 38.5, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Wars', N'Action / Adventure', 68.77, 0, 4.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Wars&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'God of Odyssey', N'Action / Adventure', 55.66, 0, 4.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=God%20of%20Odyssey&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Legacy 5', N'Action / Adventure', 30.36, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Legacy%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Inquisition', N'Action / Adventure', 39.81, 0, 4.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Inquisition&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Eternal', N'Action / Adventure', 54.15, 0, 3.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Eternal&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Odyssey 1', N'Action / Adventure', 54.52, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Odyssey%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Hill II', N'Action / Adventure', 42.55, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Hill%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mass Hill 6', N'Action / Adventure', 62.38, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Mass%20Hill%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Fantasy', N'Action / Adventure', 58.21, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Rebirth', N'Action / Adventure', 66.64, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Rebirth&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Call of Wars', N'Action / Adventure', 31.22, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Call%20of%20Wars&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Horizon Duty', N'Action / Adventure', 68.38, 0, 4.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Horizon%20Duty&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Eternal 3', N'Action / Adventure', 49.13, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Eternal%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Assassin''s Zero Dawn 12', N'Action / Adventure', 35.24, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Assassin's%20Zero%20Dawn%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Legends', N'Action / Adventure', 66.71, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Legends&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Silent Awakening', N'Action / Adventure', 51.5, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Silent%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Origins', N'Action / Adventure', 32.48, 0, 4.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Origins&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Destiny Spider-Man 9', N'Action / Adventure', 46.31, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Destiny%20Spider-Man%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Protocol', N'Action / Adventure', 32.41, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Protocol&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Evil 1', N'Action / Adventure', 34.5, 0, 3.9, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Evil%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'God of Rebirth 12', N'Action / Adventure', 64.61, 0, 4.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=God%20of%20Rebirth%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Silent War', N'Action / Adventure', 54.97, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Silent%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cyber Zero Dawn 4', N'Action / Adventure', 63.18, 0, 4.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Cyber%20Zero%20Dawn%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Gears of Ring 9', N'Action / Adventure', 44.84, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Gears%20of%20Ring%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Grand Theft War', N'Action / Adventure', 61.9, 0, 4.9, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Grand%20Theft%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Evil 12', N'Action / Adventure', 51.61, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Evil%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Assassin''s Legacy', N'Action / Adventure', 69.33, 0, 4.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Assassin's%20Legacy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Destiny Spider-Man', N'Action / Adventure', 58.98, 0, 4.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Destiny%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Spider-Man', N'Action / Adventure', 44.54, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Hill 10', N'Action / Adventure', 30.79, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Hill%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Grand Theft Hill', N'Action / Adventure', 40.92, 0, 4.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Grand%20Theft%20Hill&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mass Effect II', N'Action / Adventure', 41.63, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Mass%20Effect%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Doom Protocol', N'Action / Adventure', 35.37, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Doom%20Protocol&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Uncharted Auto', N'Action / Adventure', 65.72, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Uncharted%20Auto&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Horizon Duty', N'Action / Adventure', 51.19, 0, 3.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Horizon%20Duty&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Grand Theft Legacy 11', N'Action / Adventure', 60, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Grand%20Theft%20Legacy%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Wars', N'Action / Adventure', 37.38, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Wars&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Eternal', N'Action / Adventure', 38.97, 0, 3.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Eternal&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'God of Rebirth 12', N'Action / Adventure', 32.67, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=God%20of%20Rebirth%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Destiny Awakening', N'Action / Adventure', 61.24, 0, 4.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Destiny%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Ring II', N'Action / Adventure', 35.1, 0, 3.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Ring%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Marvel''s Odyssey: Definitive Edition', N'Action / Adventure', 66.54, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Marvel's%20Odyssey%3A%20Definitive%20Edition&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Fantasy II', N'Action / Adventure', 49.74, 0, 4.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Fantasy%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Elden Inquisition 14', N'Action / Adventure', 65.8, 0, 4.9, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Elden%20Inquisition%2014&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Halo Nexus II', N'Action / Adventure', 44.17, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Halo%20Nexus%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Legacy', N'Action / Adventure', 41.47, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Legacy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Assassin''s Awakening 1', N'Action / Adventure', 51.67, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Assassin's%20Awakening%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Uncharted Inquisition II', N'Action / Adventure', 68.17, 0, 4.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Uncharted%20Inquisition%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cyber Spider-Man', N'Action / Adventure', 68.96, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Cyber%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final War', N'Action / Adventure', 65.78, 0, 3.5, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Scrolls', N'Action / Adventure', 39.51, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20Scrolls&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Protocol II', N'Action / Adventure', 60.5, 0, 3.6, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20Protocol%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield War 7', N'Action / Adventure', 35.45, 0, 3.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20War%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cyber Scrolls 10', N'Action / Adventure', 54.8, 0, 4.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Cyber%20Scrolls%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mass Fantasy', N'Action / Adventure', 62.66, 0, 4.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Mass%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Call of Nexus', N'Action / Adventure', 36.83, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Call%20of%20Nexus&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Red Dead Evil', N'Action / Adventure', 48.95, 0, 3.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Red%20Dead%20Evil&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Battlefield Spider-Man', N'Action / Adventure', 61.74, 0, 3.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Battlefield%20Spider-Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Silent Evil 3', N'Action / Adventure', 56.65, 0, 4.1, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Silent%20Evil%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Awakening', N'Action / Adventure', 56.21, 0, 4.8, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Final%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Inquisition II', N'Action / Adventure', 63.98, 0, 4.3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Inquisition%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Elder Protocol 6', N'Action / Adventure', 54.64, 0, 3.7, N'https://fakeimg.pl/250x150/111111/ffffff/?text=The%20Elder%20Protocol%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Call of War', N'Action / Adventure', 43.11, 0, 4.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Call%20of%20War&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'God of Eternal', N'Action / Adventure', 62.98, 0, 3.2, N'https://fakeimg.pl/250x150/111111/ffffff/?text=God%20of%20Eternal&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Call of Odyssey 3', N'Action / Adventure', 38.04, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Call%20of%20Odyssey%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Silent Awakening', N'Action / Adventure', 30.43, 0, 3.4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Silent%20Awakening&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shadow of Zero Dawn', N'Action / Adventure', 49.62, 0, 3, N'https://fakeimg.pl/250x150/111111/ffffff/?text=Shadow%20of%20Zero%20Dawn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Elder Evil', N'Action / Adventure', 30.68, 0, 4, N'https://fakeimg.pl/250x150/111111/ffffff/?text=The%20Elder%20Evil&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Below', N'Indie', 8.82, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Knight', N'Indie', 8.68, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Kingdom 13', N'Indie', 22.86, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Kingdom%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Story', N'Indie', 22.78, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Cells 10', N'Indie', 16.61, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Cells%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Obra Dinn', N'Indie', 23, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Dungeon', N'Indie', 25.26, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Obra Dinn 13', N'Indie', 9.72, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Obra%20Dinn%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Kingdom', N'Indie', 21.18, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Kingdom 13', N'Indie', 18.44, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Kingdom%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Knight 1', N'Indie', 22.18, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Knight%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Goo', N'Indie', 27.18, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Goo&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Abyss', N'Indie', 14.24, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Knight', N'Indie', 11.47, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Obra Dinn II', N'Indie', 21.52, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Obra%20Dinn%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Fortress', N'Indie', 25.24, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Abyss', N'Indie', 22.98, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf World', N'Indie', 14.01, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20World&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Cells 4', N'Indie', 18.7, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Cells%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Terraria Goo', N'Indie', 8.25, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Terraria%20Goo&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Fortress', N'Indie', 22.95, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Gungeon II', N'Indie', 25.4, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Gungeon%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Fortress II', N'Indie', 17.77, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Fortress%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Obra Dinn', N'Indie', 18.69, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Story', N'Indie', 9.48, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Spire 1', N'Indie', 7.59, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Spire%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Gungeon', N'Indie', 14.33, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Gungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Rain II', N'Indie', 19.46, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Rain%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Valley', N'Indie', 7.76, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Tales 12', N'Indie', 18.04, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Tales%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Survivors', N'Indie', 18.47, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Tales 6', N'Indie', 18.85, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Tales%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Story II', N'Indie', 29.05, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Story%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Below', N'Indie', 18.78, 0, 3.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Below 6', N'Indie', 26.39, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Below%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Terraria Valley', N'Indie', 26.73, 0, 3.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Terraria%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Knight', N'Indie', 7.27, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Story', N'Indie', 18.37, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Survivors', N'Indie', 23.85, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Below 9', N'Indie', 28.04, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Below%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Spire', N'Indie', 7.9, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Spire&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead World', N'Indie', 21.97, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20World&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Spire 7', N'Indie', 26.13, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Spire%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Gungeon', N'Indie', 22.66, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Gungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Kingdom', N'Indie', 14.48, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Terraria Isaac', N'Indie', 14.88, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Terraria%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Knight', N'Indie', 24.55, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Obra Dinn', N'Indie', 15.4, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Survivors', N'Indie', 7.95, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Saga', N'Indie', 11.46, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Saga&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Kingdom', N'Indie', 24.87, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Below 7', N'Indie', 22.56, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Below%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Abyss 8', N'Indie', 29.08, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Abyss%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Rain', N'Indie', 10.22, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Rain 14', N'Indie', 7.1, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Rain%2014&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Kingdom', N'Indie', 16.53, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Kingdom II', N'Indie', 11.76, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Kingdom%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Obra Dinn', N'Indie', 29, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Abyss', N'Indie', 5.23, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Tales 8', N'Indie', 20.63, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Tales%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Kingdom', N'Indie', 12.45, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Story', N'Indie', 15.88, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Spire', N'Indie', 16.95, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Spire&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Story', N'Indie', 5.92, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the World II', N'Indie', 26.32, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20World%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Isaac', N'Indie', 29.09, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Spire 4', N'Indie', 6.13, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Spire%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Gungeon', N'Indie', 7.12, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Gungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Story 7', N'Indie', 26.24, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Story%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Below 13', N'Indie', 16.31, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Below%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Below', N'Indie', 29.22, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Valley', N'Indie', 23.52, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Rain', N'Indie', 10.3, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Isaac 11', N'Indie', 15.07, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Isaac%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Isaac', N'Indie', 7.24, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Obra Dinn', N'Indie', 22.85, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Survivors', N'Indie', 11.61, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Cells', N'Indie', 19, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Abyss', N'Indie', 17.37, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Fortress 6', N'Indie', 5.59, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Fortress%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Dungeon 6', N'Indie', 23.03, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Dungeon%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Knight', N'Indie', 7.79, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Cells 1', N'Indie', 21.67, 0, 3.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Cells%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Obra Dinn II', N'Indie', 29.95, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Obra%20Dinn%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Knight', N'Indie', 11.38, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Dungeon', N'Indie', 9.52, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Abyss', N'Indie', 8.38, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Saga', N'Indie', 26.78, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Saga&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Rain', N'Indie', 25.7, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Below', N'Indie', 27.54, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Below 11', N'Indie', 26.69, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Below%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Fortress', N'Indie', 15.21, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf World', N'Indie', 6.73, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20World&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Saga', N'Indie', 12.32, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Saga&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Saga 7', N'Indie', 16.16, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Saga%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Obra Dinn 1', N'Indie', 13.53, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Obra%20Dinn%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Rain', N'Indie', 24.33, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Gungeon', N'Indie', 24.74, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Gungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Wilds 7', N'Indie', 24.28, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Wilds%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Dungeon', N'Indie', 15.09, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Wilds 6', N'Indie', 21.15, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Wilds%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Goo 4', N'Indie', 28.11, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Goo%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Knight 8', N'Indie', 17.81, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Knight%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of World', N'Indie', 25.01, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20World&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Knight', N'Indie', 6.06, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Knight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Survivors 9', N'Indie', 16.7, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Survivors%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Obra Dinn 8', N'Indie', 26.59, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Obra%20Dinn%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Rain', N'Indie', 20.15, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Kingdom', N'Indie', 23.8, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Goo 8', N'Indie', 12.66, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Goo%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Fortress II', N'Indie', 11.53, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Fortress%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Tales', N'Indie', 28.37, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Tales&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Dungeon', N'Indie', 19.71, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Obra Dinn', N'Indie', 17.24, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Terraria Kingdom', N'Indie', 19.77, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Terraria%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Story', N'Indie', 18.19, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Spire', N'Indie', 12.69, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Spire&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Fortress', N'Indie', 11.98, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Goo 8', N'Indie', 12.4, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Goo%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Cells', N'Indie', 29.93, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Below', N'Indie', 6.54, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Cells', N'Indie', 24.95, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Below', N'Indie', 29.57, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Cells', N'Indie', 14.68, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel World 9', N'Indie', 21.51, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20World%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Below', N'Indie', 8.88, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Story', N'Indie', 25.25, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Valley', N'Indie', 19.86, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Wilds', N'Indie', 5.83, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Obra Dinn', N'Indie', 25.86, 0, 3.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Obra Dinn', N'Indie', 20.78, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Cells', N'Indie', 9.66, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Cells', N'Indie', 7.02, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Dungeon 8', N'Indie', 11.14, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Dungeon%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Below', N'Indie', 9.71, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Story 2', N'Indie', 29.91, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Story%202&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Fortress', N'Indie', 6.94, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Fortress', N'Indie', 15.81, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Abyss', N'Indie', 16.18, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Cells 11', N'Indie', 7.67, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Cells%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Survivors II', N'Indie', 19.89, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Survivors%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Spire', N'Indie', 27.93, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Spire&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Valley', N'Indie', 28.71, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Dungeon', N'Indie', 9.32, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Enter the Rain II', N'Indie', 24.69, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Enter%20the%20Rain%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Saga 5', N'Indie', 24.17, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Saga%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Isaac', N'Indie', 27.94, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Knight 7', N'Indie', 15.05, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Knight%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Survivors', N'Indie', 12.18, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Wilds', N'Indie', 24.26, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Obra Dinn', N'Indie', 6.36, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Stardew Obra Dinn', N'Indie', 14, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Stardew%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Wilds', N'Indie', 17.26, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Saga', N'Indie', 17.09, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Saga&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Goo', N'Indie', 25.83, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Goo&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Wilds 11', N'Indie', 14.41, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Wilds%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Rain', N'Indie', 17.15, 0, 3.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Isaac', N'Indie', 23.71, 0, 4.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Dungeon 12', N'Indie', 27.88, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Dungeon%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Obra Dinn 3', N'Indie', 20.45, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Obra%20Dinn%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Gungeon 3', N'Indie', 8.31, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Gungeon%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Kingdom', N'Indie', 10.88, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Abyss', N'Indie', 15.14, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Abyss&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Wilds 4', N'Indie', 29.1, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Wilds%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Isaac 9', N'Indie', 13.36, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Isaac%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Fortress', N'Indie', 13.32, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Fortress&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Cells', N'Indie', 24.68, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Outer Obra Dinn', N'Indie', 20.07, 0, 3.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Outer%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Vampire Obra Dinn', N'Indie', 21.98, 0, 4.4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Vampire%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Hollow Wilds', N'Indie', 12.18, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Hollow%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Goo', N'Indie', 10.38, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Goo&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Story', N'Indie', 18.74, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Cells', N'Indie', 29.82, 0, 3.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Tales', N'Indie', 19.67, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Tales&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Wilds 13', N'Indie', 6.09, 0, 4.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Wilds%2013&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Wilds', N'Indie', 23.39, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Spire', N'Indie', 6.8, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Spire&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Story', N'Indie', 22.51, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Cells', N'Indie', 16.7, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Kingdom', N'Indie', 17.68, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Dungeon', N'Indie', 9, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Dungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Rain', N'Indie', 11.51, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Rain&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Survivors 14', N'Indie', 29.02, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Survivors%2014&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Cuphead Isaac', N'Indie', 16.11, 0, 3.2, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Cuphead%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Wilds', N'Indie', 24.46, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Return of Kingdom', N'Indie', 25.03, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Return%20of%20Kingdom&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Spelunky Dungeon II', N'Indie', 20.16, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Spelunky%20Dungeon%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Survivors', N'Indie', 25.13, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Survivors&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Valley', N'Indie', 20.84, 0, 4.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Valley&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Story', N'Indie', 22.57, 0, 3.1, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Story&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Bastion Isaac', N'Indie', 20.93, 0, 3.6, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Bastion%20Isaac&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Wilds 7', N'Indie', 10.86, 0, 4.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Wilds%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Darkest Knight 4', N'Indie', 8.85, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Darkest%20Knight%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Tales', N'Indie', 28.43, 0, 4.7, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Tales&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Wilds', N'Indie', 19.05, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Binding of Goo 1', N'Indie', 26.55, 0, 3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Binding%20of%20Goo%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Gungeon', N'Indie', 12.14, 0, 4.5, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Gungeon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Factorio Obra Dinn', N'Indie', 11.52, 0, 4.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Factorio%20Obra%20Dinn&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Celeste Wilds', N'Indie', 22.91, 0, 4, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Celeste%20Wilds&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Shovel Kingdom II', N'Indie', 20.49, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Shovel%20Kingdom%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dead Below', N'Indie', 12.88, 0, 3.3, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dead%20Below&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Undertale Dungeon 12', N'Indie', 11.36, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Undertale%20Dungeon%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Slay the Gungeon II', N'Indie', 20.12, 0, 3.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Slay%20the%20Gungeon%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Dwarf Cells', N'Indie', 28.98, 0, 3.9, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Dwarf%20Cells&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Risk of Rain 1', N'Indie', 7.4, 0, 4.8, N'https://fakeimg.pl/250x150/34495e/ffffff/?text=Risk%20of%20Rain%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Bound', N'Retro', 13.34, 0, 4.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Fight II', N'Retro', 9.77, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Fight%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Force 6', N'Retro', 3.61, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Force%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Mana', N'Retro', 2.09, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Mana&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Secret of Force', N'Retro', 7.06, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Secret%20of%20Force&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Fighter II', N'Retro', 7.69, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Fighter%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Metroid Axe 7', N'Retro', 7.01, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Metroid%20Axe%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Bros', N'Retro', 3.28, 0, 4.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Bros&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Pac Fight 5', N'Retro', 3.48, 0, 3.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Pac%20Fight%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Kong', N'Retro', 2, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Axe', N'Retro', 0.72, 0, 4.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Axe&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mega Dragon', N'Retro', 10.67, 0, 3.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mega%20Dragon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Fantasy', N'Retro', 5.46, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Bros 12', N'Retro', 9.14, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Bros%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Quest', N'Retro', 10.8, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Quest&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Fight', N'Retro', 4.49, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Fight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Invaders', N'Retro', 9.61, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Invaders&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Ninja Quest 6', N'Retro', 7.74, 0, 4.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Ninja%20Quest%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Trigger', N'Retro', 10.72, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Trigger&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Sonic the Trigger', N'Retro', 9.06, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Sonic%20the%20Trigger&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Man', N'Retro', 12.23, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Final%20Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Donkey Trigger 4', N'Retro', 8.36, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Donkey%20Trigger%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Force 8', N'Retro', 6.59, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Force%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Quest', N'Retro', 4.49, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Quest&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Hedgehog', N'Retro', 14.59, 0, 4.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Final%20Hedgehog&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Kong', N'Retro', 7.6, 0, 3.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Fighter 3', N'Retro', 2.71, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Fighter%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Mario 3', N'Retro', 1.41, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Mario%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Ninja Zelda 11', N'Retro', 6.74, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Ninja%20Zelda%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Fight II', N'Retro', 13.07, 0, 4.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Fight%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Zelda 14', N'Retro', 3.44, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Zelda%2014&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Bros', N'Retro', 11.39, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Bros&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Metroid Mario', N'Retro', 13.43, 0, 3.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Metroid%20Mario&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Space Bound 12', N'Retro', 6.68, 0, 3.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Space%20Bound%2012&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Sonic the Gaiden 7', N'Retro', 7.37, 0, 3.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Sonic%20the%20Gaiden%207&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Ninja Bros 6', N'Retro', 9.72, 0, 4.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Ninja%20Bros%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Axe 5', N'Retro', 0.71, 0, 4.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Final%20Axe%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Kombat 10', N'Retro', 2.94, 0, 3.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Kombat%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Axe', N'Retro', 12.51, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Axe&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Axe 1', N'Retro', 12.75, 0, 4.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Axe%201&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Trigger', N'Retro', 8.32, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Trigger&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Donkey Man', N'Retro', 7.51, 0, 3.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Donkey%20Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Space Mario', N'Retro', 10.03, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Space%20Mario&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Kong', N'Retro', 1.13, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Kong', N'Retro', 8.27, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Metroid Trigger 5', N'Retro', 8.13, 0, 4.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Metroid%20Trigger%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Fight', N'Retro', 10.4, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Fight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Fight 10', N'Retro', 13.77, 0, 3.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Fight%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Mana II', N'Retro', 6.03, 0, 4.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Mana%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Mario 10', N'Retro', 4.84, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Mario%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Gaiden', N'Retro', 2.15, 0, 3.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Gaiden&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Bros', N'Retro', 9.84, 0, 4.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Bros&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Man', N'Retro', 0.64, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Chrono Invaders', N'Retro', 12.03, 0, 3.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Chrono%20Invaders&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Kombat', N'Retro', 4.59, 0, 4.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Kombat&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Hedgehog', N'Retro', 14.63, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Hedgehog&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Kombat', N'Retro', 10.91, 0, 4.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Kombat&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Man', N'Retro', 5.35, 0, 3.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Space Mario 2', N'Retro', 9.48, 0, 4.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Space%20Mario%202&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Zelda', N'Retro', 8.38, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Zelda&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Fight 3', N'Retro', 10.08, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Fight%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Sonic the Fight 3', N'Retro', 12.3, 0, 3.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Sonic%20the%20Fight%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Donkey Trigger', N'Retro', 5.18, 0, 3.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Donkey%20Trigger&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Sonic the Hedgehog', N'Retro', 4.2, 0, 4.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Sonic%20the%20Hedgehog&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Chrono Kombat 8', N'Retro', 6.52, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Chrono%20Kombat%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Stars: Definitive Edition', N'Retro', 2.83, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Stars%3A%20Definitive%20Edition&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Sonic the Man 9', N'Retro', 11.28, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Sonic%20the%20Man%209&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Street Bound', N'Retro', 2.25, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Street%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Fight II', N'Retro', 2.36, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Fight%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mega Fight II', N'Retro', 3.2, 0, 4.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mega%20Fight%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Mario 3', N'Retro', 5.8, 0, 3.3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Mario%203&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Bound', N'Retro', 1.9, 0, 4.5, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Final Man II', N'Retro', 11, 0, 4.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Final%20Man%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Bound', N'Retro', 8.95, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Fantasy 8', N'Retro', 14.49, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Fantasy%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Fantasy', N'Retro', 5.64, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Kong', N'Retro', 8.98, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Super Bound', N'Retro', 12.83, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Super%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Fight', N'Retro', 12.73, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Fight&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Chrono Mana', N'Retro', 11.56, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Chrono%20Mana&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Metroid Bound', N'Retro', 0.47, 0, 4.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Metroid%20Bound&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Gaiden', N'Retro', 4.57, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Gaiden&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Earth Bound 5', N'Retro', 13.32, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Earth%20Bound%205&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Man 10', N'Retro', 5.37, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Man%2010&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Bound 11', N'Retro', 8.34, 0, 4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Bound%2011&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mega Zelda 8', N'Retro', 2.96, 0, 4.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mega%20Zelda%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Kombat', N'Retro', 6.87, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Kombat&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Donkey Trigger 8', N'Retro', 12.53, 0, 4.4, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Donkey%20Trigger%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Space Dragon 14', N'Retro', 6.81, 0, 4.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Space%20Dragon%2014&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mega Force II', N'Retro', 6.16, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mega%20Force%20II&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Chrono Man', N'Retro', 5.85, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Chrono%20Man&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Pac Fantasy', N'Retro', 12.91, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Pac%20Fantasy&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Hedgehog 8', N'Retro', 13.5, 0, 3, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Hedgehog%208&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Metroid Dragon', N'Retro', 14.87, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Metroid%20Dragon&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Zelda', N'Retro', 2.79, 0, 4.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Zelda&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Stars', N'Retro', 5.92, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Stars&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Secret of Kong', N'Retro', 3.55, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Secret%20of%20Kong&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Double Kombat', N'Retro', 13.16, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Double%20Kombat&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'The Legend of Trigger', N'Retro', 10.7, 0, 3.1, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=The%20Legend%20of%20Trigger&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Stars 4', N'Retro', 10.18, 0, 4.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Stars%204&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Castlevania Hedgehog', N'Retro', 4.81, 0, 3.8, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Castlevania%20Hedgehog&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Golden Mario', N'Retro', 11.28, 0, 3.9, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Golden%20Mario&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Mortal Quest 6', N'Retro', 13.29, 0, 3.6, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Mortal%20Quest%206&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Galaga Invaders', N'Retro', 12.43, 0, 3.2, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Galaga%20Invaders&font=roboto');

INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'Contra Bros II', N'Retro', 6.48, 0, 3.7, N'https://fakeimg.pl/250x150/e1b12c/ffffff/?text=Contra%20Bros%20II&font=roboto');

GO

