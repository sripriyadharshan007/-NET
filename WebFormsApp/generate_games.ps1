$outSqlPath = "d:\.net\WebFormsApp\huge_seed.sql"
Set-Content -Path $outSqlPath -Value "USE GameStore;`r`nGO`r`nTRUNCATE TABLE Library;`r`nDELETE FROM Games;`r`nDBCC CHECKIDENT ('Games', RESEED, 0);`r`nGO`r`n" -Encoding UTF8

$aaaPrefixes = @("Grand Theft", "Call of", "Assassin's", "Shadow of", "Cyber", "Elden", "Red Dead", "Final", "Star", "Halo", "Mass", "God of", "Resident", "The Elder", "Gears of", "Horizon", "Doom", "Battlefield", "Destiny", "Uncharted", "Silent", "Marvel's")
$aaaSuffixes = @("Duty", "Auto", "Nexus", "Ring", "Fantasy", "Wars", "Effect", "War", "Evil", "Scrolls", "Origins", "Rebirth", "Legends", "Protocol", "Zero Dawn", "Eternal", "Inquisition", "Legacy", "Awakening", "Odyssey", "Hill", "Spider-Man")

$indiePrefixes = @("Hollow", "Stardew", "Celeste", "Outer", "Dead", "Slay the", "Binding of", "Darkest", "Risk of", "Enter the", "Shovel", "Spelunky", "Undertale", "Cuphead", "Return of", "Vampire", "Dwarf", "Terraria", "Factorio", "Bastion")
$indieSuffixes = @("Knight", "Valley", "Wilds", "Cells", "Spire", "Isaac", "Dungeon", "Rain", "Gungeon", "Tales", "Goo", "Obra Dinn", "Kingdom", "Survivors", "Fortress", "World", "Abyss", "Below", "Story", "Saga")

$retroPrefixes = @("Super", "Mega", "Chrono", "Final", "Street", "Pac", "Donkey", "Sonic the", "Castlevania", "Earth", "Secret of", "The Legend of", "Metroid", "Space", "Galaga", "Contra", "Double", "Golden", "Ninja", "Mortal")
$retroSuffixes = @("Mario", "Man", "Trigger", "Fight", "Fighter", "Kong", "Hedgehog", "Bound", "Mana", "Fantasy", "Bros", "Quest", "Zelda", "Invaders", "Dragon", "Axe", "Gaiden", "Kombat", "Stars", "Force")

function GenGames($count, $prefixes, $suffixes, $genre, $minPrice, $maxPrice, $color1) {
    for ($i = 0; $i -lt $count; $i++) {
        $pre = $prefixes | Get-Random
        $suf = $suffixes | Get-Random
        $num = Get-Random -Minimum 1 -Maximum 15
        
        $title = "$pre $suf"
        
        $chance = Get-Random -Minimum 1 -Maximum 100
        if ($chance -lt 25) { $title += " $num" }
        if ($chance -gt 90) { $title += " II" }
        if ($chance -eq 50) { $title += ": Definitive Edition" }

        $sqlTitle = $title.Replace("'", "''")
        
        $price = [math]::Round((Get-Random -Minimum ($minPrice*10) -Maximum ($maxPrice*10)) / 10, 2)
        if ($price -eq 0 -and $genre -ne "Indie") { $price = 9.99 }
        
        $rating = [math]::Round((Get-Random -Minimum 30 -Maximum 50) / 10, 1)
        
        $urlTitle = [uri]::EscapeDataString($title)
        $img = "https://fakeimg.pl/250x150/$color1/ffffff/?text=$urlTitle&font=roboto"
        
        $batch = "INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'$sqlTitle', N'$genre', $price, 0, $rating, N'$img');`r`n"
        Add-Content -Path $outSqlPath -Value $batch -Encoding UTF8
    }
    Write-Host "Generated $count $genre games."
}

GenGames 105 $aaaPrefixes $aaaSuffixes "Action / Adventure" 29.99 69.99 "111111"
GenGames 205 $indiePrefixes $indieSuffixes "Indie" 4.99 29.99 "34495e"
GenGames 105 $retroPrefixes $retroSuffixes "Retro" 0.00 14.99 "e1b12c"

Add-Content -Path $outSqlPath -Value "GO`r`n" -Encoding UTF8

Write-Host "Executing huge SQL insert mapping for exactly 415 procedurally generated entries!"
try {
    & sqlcmd -S "(LocalDb)\MSSQLLocalDB" -i $outSqlPath
    Write-Host "Local Procedural Seed Successful!"
} catch {
    Write-Host "Seed Failed."
}
