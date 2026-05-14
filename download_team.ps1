$images = @{
    "team_hero_bg.png" = "http://localhost:3845/assets/a36ca740d123b8c86a63465720460b09b16ac7f7.png"
    "member1.png" = "http://localhost:3845/assets/a293d60e8e76c6d8a099767aa8b1bc804cbc15b5.png"
    "member2.png" = "http://localhost:3845/assets/416a51a17ae0c69563e458fa3834167415c2c358.png"
}

foreach ($key in $images.Keys) {
    try {
        Invoke-WebRequest -Uri $images[$key] -OutFile ".\assets\$key"
        Write-Host "Downloaded $key"
    } catch {
        Write-Host "Failed to download $key"
    }
}
