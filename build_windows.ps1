$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force "build/windows" | Out-Null
$output = Join-Path (Get-Location) "build/windows/Game.exe"
godot --headless --path (Get-Location) --export-release "Windows Desktop" "$output"
if ($LASTEXITCODE -ne 0) { throw "Godot export failed with exit code $LASTEXITCODE" }
if (!(Test-Path $output)) { throw "Game.exe was not created: $output" }
Write-Host "Built: $output"
