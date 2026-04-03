$outSqlPath = "d:\.net\WebFormsApp\clean_seed.sql"

# Header - just clear Games table, no Library/Cart dependency
$header = @"
USE GameStore;
GO
DELETE FROM Games;
DBCC CHECKIDENT ('Games', RESEED, 0);
GO

"@
Set-Content -Path $outSqlPath -Value $header -Encoding UTF8

$aaaTitles = @(
    "Grand Theft Auto VI","Grand Theft Auto V","Call of Duty Modern Warfare III",
    "Call of Duty Black Ops 6","Assassin's Creed Mirage","Assassin's Creed Valhalla",
    "Shadow of the Erdtree","Elden Ring","Cyberpunk 2077","Red Dead Redemption 2",
    "God of War Ragnarok","God of War","The Last of Us Part II","The Last of Us Part I",
    "Horizon Forbidden West","Horizon Zero Dawn","Ghost of Tsushima","Spider-Man 2",
    "Marvel's Spider-Man","Uncharted 4","Uncharted Legacy of Thieves",
    "Death Stranding Director's Cut","Returnal","Demon's Souls Remake",
    "Ratchet and Clank Rift Apart","Final Fantasy XVI","Final Fantasy VII Rebirth",
    "Final Fantasy VII Remake","Star Wars Jedi Survivor","Star Wars Jedi Fallen Order",
    "Batman Arkham Knight","Batman Arkham City","Halo Infinite","Halo 5 Guardians",
    "Gears 5","Gears of War 4","Forza Motorsport 8","Forza Horizon 5",
    "Microsoft Flight Simulator","Sea of Thieves","Fable","Starfield",
    "The Elder Scrolls VI","Skyrim Anniversary Edition","Fallout 5",
    "Fallout 4","Mass Effect Legendary Edition","Baldur's Gate 3",
    "Dragon Age The Veilguard","Dragon Age Inquisition","The Witcher 4",
    "The Witcher 3 Wild Hunt","Hogwarts Legacy","Diablo IV",
    "Overwatch 2","World of Warcraft The War Within","Destiny 2 The Final Shape",
    "Apex Legends Season 20","Fortnite Chapter 5","Valorant Episode 8",
    "Counter-Strike 2","Rainbow Six Siege Year 9","Battlefield 2042",
    "Battlefield V","Tom Clancy's Ghost Recon Breakpoint","Watch Dogs Legion",
    "Immortals Fenyx Rising","Far Cry 6","Far Cry 5","Steep","Riders Republic",
    "Skull and Bones","Avatar Frontiers of Pandora","Prince of Persia The Lost Crown",
    "Dead Space Remake","Resident Evil 4 Remake","Resident Evil Village",
    "Silent Hill 2 Remake","Alan Wake 2","Control","Hellblade Senua's Sacrifice",
    "Senua's Saga Hellblade II","Sekiro Shadows Die Twice","Armored Core VI",
    "Street Fighter 6","Tekken 8","Mortal Kombat 1","WWE 2K24",
    "FIFA 25","EA FC 25","NBA 2K25","Madden NFL 25",
    "Gran Turismo 7","WRC Generations","F1 24","Moto GP 24",
    "Hogwarts Legacy PC","Atomic Heart","Lies of P","Wo Long Fallen Dynasty",
    "Nioh 2","Dark Souls Remastered","Bloodborne","Monster Hunter World",
    "Monster Hunter Rise Sunbreak","Devil May Cry 5"
)

$indieTitles = @(
    "Hollow Knight","Hollow Knight Silksong","Stardew Valley","Celeste",
    "Outer Wilds","Dead Cells","Slay the Spire","Binding of Isaac Rebirth",
    "Darkest Dungeon II","Risk of Rain 2","Enter the Gungeon","Shovel Knight Dig",
    "Spelunky 2","Cuphead","Cuphead The Delicious Last Course","Return of Obra Dinn",
    "Disco Elysium","Hades","Hades II","Vampire Survivors","Dwarf Fortress",
    "Terraria","Factorio","Satisfactory","RimWorld","Kenshi","Barotrauma",
    "Caves of Qud","Noita","Crypt of the NecroDancer","Dungeon of the Endless",
    "Rogue Legacy 2","Children of Morta","Curse of the Dead Gods","Skul The Hero Slayer",
    "Dead Cells Return to Castlevania","Blasphemous","Blasphemous 2","Salt and Sanctuary",
    "Rain World","What Remains of Edith Finch","Firewatch","Oxenfree II",
    "Night in the Woods","Spiritfarer","Chicory A Colorful Tale","Omori",
    "Undertale","Deltarune Chapter 1 and 2","OneShot","Stray",
    "Little Nightmares II","Little Nightmares","Inside","Limbo",
    "Playdead's INSIDE","Ori and the Blind Forest","Ori and the Will of the Wisps",
    "Hollow Knight Godmaster","Braid Anniversary Edition","Fez","Super Meat Boy Forever",
    "Geometry Wars 3","Thomas Was Alone","The Witness","Myst","Riven",
    "Unpacking","A Short Hike","Minit","Gris","Journey",
    "Hyper Light Drifter","Katana ZERO","Hotline Miami","Hotline Miami 2",
    "Ruiner","Neon Abyss","Fury Unleashed","Gunfire Reborn","Roboquest",
    "Deep Rock Galactic","Valheim","Core Keeper","The Forest","Green Hell",
    "Subnautica","Subnautica Below Zero","The Long Dark","Don't Starve Together",
    "Terraria Journey's End","Stardew Valley 1.6","Dave the Diver","Dredge",
    "Cult of the Lamb","Potion Craft","Strange Horticulture","Loop Hero",
    "Library of Ruina","Lobotomy Corporation","Project Moon","NORCO",
    "Citizen Sleeper","In Other Waters","Heaven's Vault","Elsinore",
    "Neo Cab","Mutazione","Before Your Eyes","As Dusk Falls",
    "A Plague Tale Innocence","A Plague Tale Requiem","Pentiment","Tunic",
    "Neon White","Bomb Rush Cyberfunk","Metal: Hellsinger","Trombone Champ",
    "Pizza Tower","Pictopix","Bonkies","Rubber Bandits","Wildermyth",
    "Weird West","Trek to Yomi","Sifu","13 Sentinels Aegis Rim",
    "The Forgotten City","Backbone","Orwell Keeping an Eye on You",
    "Paradise Killer","Cruelty Squad","Ultrakill","Prodeus","Dusk",
    "Ion Fury","Duke Nukem 3D World Tour","Shadow Warrior 3","Ghostrunner 2",
    "Katana ZERO Speedrun","Neon Abyss II","Gungeon 2","Slay the Spire II",
    "Hades Arena","Vampire Survivors Tides of the Foscari","Risk of Rain Returns",
    "Rogue Legacy 3","Dead Cells Animated","Children of Morta DLC",
    "Darkest Dungeon III","Spiritfarer Farewell","Chicory DLC","Stray Cats DLC",
    "Little Nightmares III","Inside 2","Limbo Remastered","Ori III",
    "Hollow Knight Godseeker Edition","Celeste Farewell","Outer Wilds Echoes",
    "Disco Elysium Final Cut","Unpacking DLC","What Remains of Edith Finch 2",
    "Firewatch 2","Night in the Woods 2","Omori Anniversary","Undertale Anniversary",
    "Spiritfarer DLC","Gris Chapter 2","Journey Beyond","Hyper Light Drifter 2",
    "Katana ZERO DLC","Hotline Miami Collection","Ruiner Update","Neon Abyss DLC",
    "Deep Rock Galactic Season 5","Valheim Ashlands","Core Keeper Update",
    "Subnautica Below Zero Update","The Long Dark Steadfast Ranger",
    "Don't Starve Together Year of the Carrat","Dave the Diver DLC","Dredge II",
    "Cult of the Lamb Sins of the Flesh","Potion Craft Update","Loop Hero DLC",
    "Wildermyth Omenroad","Weird West Definitive Edition","Sifu Arenas",
    "Pizza Tower Update","Ultrakill ACT III","Prodeus Co-op Update",
    "Ghostrunner 2 DLC","Vampire Survivors 1.0","Bonkies Online"
)

$retroTitles = @(
    "Super Mario Bros","Super Mario Bros 3","Super Mario World","Super Mario 64",
    "Super Mario Odyssey","Super Mario Galaxy","Super Mario Sunshine",
    "The Legend of Zelda","The Legend of Zelda A Link to the Past",
    "The Legend of Zelda Ocarina of Time","The Legend of Zelda Majora's Mask",
    "The Legend of Zelda Wind Waker","The Legend of Zelda Twilight Princess",
    "Metroid","Super Metroid","Metroid Fusion","Metroid Zero Mission",
    "Mega Man X","Mega Man 2","Mega Man 11","Sonic the Hedgehog",
    "Sonic the Hedgehog 2","Sonic 3 and Knuckles","Sonic CD","Sonic Adventure 2",
    "Street Fighter II Turbo","Street Fighter Alpha 3","Street Fighter III Third Strike",
    "Street Fighter Anniversary Collection","Mortal Kombat II","Mortal Kombat Trilogy",
    "Tekken 3","Tekken Tag Tournament","Donkey Kong Country","Donkey Kong Country 2",
    "Donkey Kong Country Returns","Castlevania Symphony of the Night",
    "Castlevania Rondo of Blood","Castlevania Circle of the Moon",
    "Chrono Trigger","Final Fantasy VI","Final Fantasy VII Original",
    "Final Fantasy IX","Final Fantasy X","Secret of Mana","Secret of Evermore",
    "Earth Bound Mother 2","EarthBound Beginnings","Contra Hard Corps",
    "Contra III The Alien Wars","Double Dragon Advance","Golden Axe",
    "Golden Axe II","Golden Axe III","Ninja Gaiden NES","Ninja Gaiden Black",
    "Pac-Man Championship Edition","Ms Pac-Man","Galaga","Space Invaders",
    "Asteroids","Centipede","Dig Dug","Frogger","Pitfall","Adventure",
    "Pong Arcade","Breakout","Arkanoid","Bubble Bobble","Puzzle Bobble",
    "Tetris Classic","Tetris Effect","Dr Mario","Kirby's Dream Land",
    "Kirby Superstar","Kirby Amazing Mirror","Star Fox","Star Fox 64",
    "F-Zero","F-Zero GX","Wave Race 64","1080 Snowboarding",
    "Pilotwings 64","Pokemon Red and Blue","Pokemon Gold and Silver",
    "Pokemon Ruby and Sapphire","Banjo-Kazooie","Banjo-Tooie",
    "Conker's Bad Fur Day","Blast Corps","GoldenEye 007",
    "Perfect Dark","Diddy Kong Racing","Bomberman 64","Chameleon Twist",
    "Jet Force Gemini","Mickey Mania","Aladdin SNES","The Lion King",
    "Duck Tales","Chip n Dale Rescue Rangers","DuckTales Remastered"
)

function AppendSQL($titles, $genre, $minP, $maxP) {
    $batch = ""
    foreach ($title in $titles) {
        $sqlTitle = $title.Replace("'", "''")
        $price = [math]::Round((Get-Random -Minimum ([int]($minP*100)) -Maximum ([int]($maxP*100))) / 100, 2)
        $rating = [math]::Round((Get-Random -Minimum 35 -Maximum 50) / 10, 1)
        $img = "https://cdn.cloudflare.steamstatic.com/steam/apps/$((Get-Random -Minimum 220000 -Maximum 1900000))/header.jpg"
        $batch += "INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'$sqlTitle', N'$genre', $price, 0, $rating, N'$img');`r`n"
    }
    $batch += "GO`r`n"
    Add-Content -Path $outSqlPath -Value $batch -Encoding UTF8
}

AppendSQL $aaaTitles "Action / Adventure" 29.99 69.99
AppendSQL $indieTitles "Indie" 4.99 29.99
AppendSQL $retroTitles "Retro" 0.99 14.99

Write-Host "Executing clean seeding of $($aaaTitles.Count + $indieTitles.Count + $retroTitles.Count) games..."
& sqlcmd -S "(LocalDb)\MSSQLLocalDB" -i $outSqlPath
Write-Host "Done!"
