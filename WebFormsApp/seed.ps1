[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$outSqlPath = "d:\.net\WebFormsApp\seed_massive.sql"
Set-Content -Path $outSqlPath -Value "USE GameStore;`r`nGO`r`nTRUNCATE TABLE Library;`r`nDELETE FROM Games;`r`nDBCC CHECKIDENT ('Games', RESEED, 0);`r`nGO`r`n" -Encoding UTF8

function AppendGames($genreUrl, $targetCount, $assignedGenre) {
    Write-Host "Fetching $targetCount games from $genreUrl..."
    try {
        $response = Invoke-RestMethod -Uri $genreUrl -TimeoutSec 30
    } catch {
        Write-Host "Failed to fetch $genreUrl : $_"
        return
    }
    
    $count = 0
    $batch = ""
    foreach ($key in $response.PSObject.Properties.Name) {
        if ($count -ge $targetCount) { break }
        
        $game = $response.$key
        if (-not $game.name) { continue }
        
        $rawPrice = $game.price
        if ($rawPrice -eq $null -or $rawPrice -eq "") { $rawPrice = 0 }
        $price = [math]::Round([decimal]$rawPrice / 100, 2)
        
        if ($assignedGenre -eq "Action / Adventure" -and $price -lt 19.99) {
            $price = 49.99
        }
        if ($assignedGenre -eq "Retro" -and $price -eq 0.00) {
            $price = 9.99
        }
        
        $pos = [int]$game.positive
        $neg = [int]$game.negative
        $rating = 4.0
        if (($pos + $neg) -gt 0) {
            $rating = [math]::Round(($pos / ($pos + $neg)) * 5.0, 1)
        }
        if ($rating -lt 1.0) { $rating = 1.0 }

        $title = $game.name.Replace("'", "''")
        $img = "https://cdn.akamai.steamstatic.com/steam/apps/$($game.appid)/header.jpg"
        
        $batch += "INSERT INTO Games (Title, Genre, Price, Discount, Rating, ImageUrl) VALUES (N'$title', N'$assignedGenre', $price, 0, $rating, N'$img');`r`n"
        $count++
    }
    $batch += "GO`r`n"
    Add-Content -Path $outSqlPath -Value $batch -Encoding UTF8
    Write-Host "Successfully queued $count games for $assignedGenre."
}

AppendGames "https://steamspy.com/api.php?request=genre&genre=Action" 100 "Action / Adventure"
AppendGames "https://steamspy.com/api.php?request=genre&genre=Indie" 200 "Indie"
AppendGames "https://steamspy.com/api.php?request=tag&tag=Retro" 100 "Retro"

Write-Host "Executing massive SQL insert mapping (400 records)..."
try {
    & sqlcmd -S "(LocalDb)\MSSQLLocalDB" -i $outSqlPath
    Write-Host "Seed completed successfully!"
} catch {
    Write-Host "Seed executed with warnings or failed."
}
