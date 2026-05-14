$images = @{
    "hero_bg.png" = "http://localhost:3845/assets/5b4dae6847e1481b7301daef36915e385cacb8a1.png"
    "ai_integration.png" = "http://localhost:3845/assets/0b609bf88a20865f25c46d5cadb908e87cc04d44.png"
    "occult.png" = "http://localhost:3845/assets/4a8922f098f0e5ffb4a834db0ca550e529a5b3ba.png"
    "features_container1.svg" = "http://localhost:3845/assets/94bb0aeb360a328bf4124ede74908f5043485113.svg"
    "features_icon.svg" = "http://localhost:3845/assets/26e25bf4238ff174b2d7c0cb121c5836140ce27c.svg"
    "journey_1.svg" = "http://localhost:3845/assets/830799417a9772efc45affea4eebcdcf6867426e.svg"
    "journey_2.svg" = "http://localhost:3845/assets/b581240bf34353de272f8e52cf95874dfbeefac1.svg"
    "journey_3.svg" = "http://localhost:3845/assets/7773baf53efcf592c628f67c4af35e93bce4d6d7.svg"
    "journey_4.svg" = "http://localhost:3845/assets/ed9053bb54ad634ab55832cfb5ef3b23eb49b12e.svg"
    "cta_icon.svg" = "http://localhost:3845/assets/ceeb3737c14b2287d123e57ac226a9012abb2b06.svg"
}

New-Item -ItemType Directory -Force -Path .\assets | Out-Null

foreach ($key in $images.Keys) {
    try {
        Invoke-WebRequest -Uri $images[$key] -OutFile ".\assets\$key"
        Write-Host "Downloaded $key"
    } catch {
        Write-Host "Failed to download $key"
    }
}
