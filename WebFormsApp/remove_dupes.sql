USE GameStore;

-- First, fix the ImageUrl on the keepers so they use local assets
UPDATE Games SET ImageUrl = '/images/games/apex_legends.jpg'       WHERE Id = 58;
UPDATE Games SET ImageUrl = '/images/games/baldurs_gate_3.jpg'     WHERE Id = 48;
UPDATE Games SET ImageUrl = '/images/games/civilization_vii.jpg'   WHERE Id = 426;
UPDATE Games SET ImageUrl = '/images/games/counter_strike_2.jpg'   WHERE Id = 61;
UPDATE Games SET ImageUrl = '/images/games/cyberpunk_2077.jpg'     WHERE Id = 9;
UPDATE Games SET ImageUrl = '/images/games/forza_horizon_5.jpg'    WHERE Id = 38;
UPDATE Games SET ImageUrl = '/images/games/grand_theft_auto_v.jpg' WHERE Id = 2;
UPDATE Games SET ImageUrl = '/images/games/grand_theft_auto_vi.jpg' WHERE Id = 1;
UPDATE Games SET ImageUrl = '/images/games/hades_ii.jpg'           WHERE Id = 424;
UPDATE Games SET ImageUrl = '/images/games/hollow_knight.jpg'      WHERE Id = 428;
UPDATE Games SET ImageUrl = '/images/games/red_dead_redemption_2.jpg' WHERE Id = 10;
UPDATE Games SET ImageUrl = '/images/games/spider_man_2.jpg'       WHERE Id = 18;
UPDATE Games SET ImageUrl = '/images/games/stardew_valley.jpg'     WHERE Id = 425;
UPDATE Games SET ImageUrl = '/images/games/valorant.jpg'           WHERE Id = 60;

-- Fix prices on keepers that were wrong
UPDATE Games SET Price = 29.99 WHERE Id = 2;  -- GTA V correct price

-- Now delete all duplicate entries, keeping only the best ID per title:
-- Apex Legends: keep 58, delete 409, 422
DELETE FROM Games WHERE Id IN (409, 422);

-- Baldur's Gate 3: keep 48, delete 416, 429
DELETE FROM Games WHERE Id IN (416, 429);

-- Civilization VII: keep 426 (has local image), delete 413
DELETE FROM Games WHERE Id IN (413);

-- Counter-Strike 2: keep 61, delete 414, 427
DELETE FROM Games WHERE Id IN (414, 427);

-- Cyberpunk 2077: keep 9, delete 419
DELETE FROM Games WHERE Id IN (419);

-- Forza Horizon 5: keep 38, delete 417, 430
DELETE FROM Games WHERE Id IN (417, 430);

-- Grand Theft Auto V: keep 2, delete 418
DELETE FROM Games WHERE Id IN (418);

-- Grand Theft Auto VI: keep 1, delete 408
DELETE FROM Games WHERE Id IN (408);

-- HADES II: keep 424 (local image), delete 411
DELETE FROM Games WHERE Id IN (411);

-- Hollow Knight: keep 428 (local image), delete 415
DELETE FROM Games WHERE Id IN (415);

-- Red Dead Redemption 2: keep 10, delete 421
DELETE FROM Games WHERE Id IN (421);

-- Spider-Man 2: keep 18, delete 420
DELETE FROM Games WHERE Id IN (420);

-- Stardew Valley: keep 425 (local image), delete 412
DELETE FROM Games WHERE Id IN (412);

-- Valorant: keep 60, delete 410, 423
DELETE FROM Games WHERE Id IN (410, 423);

-- Verify: show remaining count and confirm no dupes
SELECT COUNT(*) AS TotalGames FROM Games;
SELECT Title, COUNT(*) AS cnt FROM Games GROUP BY Title HAVING COUNT(*) > 1;
