# Richtet VS Code ein: Material Icon Theme + Demo-Workspace. Fenster bleibt offen.
$ErrorActionPreference = 'Stop'
$ws = 'D:\workspace\Claude_Wsp\demo-workspace'

Write-Host "1/4 Pruefe, ob VS Code (Befehl 'code') vorhanden ist ..." -ForegroundColor Cyan
if (-not (Get-Command code -ErrorAction SilentlyContinue)) { throw "Befehl 'code' nicht gefunden. VS Code installieren und Terminal neu starten." }

Write-Host "2/4 Installiere Material Icon Theme ..." -ForegroundColor Cyan
code --install-extension PKief.material-icon-theme --force

Write-Host "3/4 Lege Demo-Workspace an: $ws" -ForegroundColor Cyan
New-Item -ItemType Directory -Force $ws | Out-Null
$files = [ordered]@{
 'app.py'           = "def main():`n    print('Hallo aus dem Demo-Workspace')`n`nif __name__ == '__main__':`n    main()`n"
 'index.html'       = "<!DOCTYPE html>`n<html lang=`"de`">`n<head><meta charset=`"utf-8`"><title>Demo</title><link rel=`"stylesheet`" href=`"style.css`"></head>`n<body><h1>Demo</h1></body>`n</html>`n"
 'style.css'        = "body { font-family: sans-serif; }`n"
 'config.json'      = "{`n  `"name`": `"demo`",`n  `"version`": 1`n}`n"
 '.env'             = "DEMO_KEY=nur-ein-beispiel`n"
 '.gitignore'       = ".env`n__pycache__/`n"
 'README.md'        = "# Demo-Workspace`n`nBeispieldateien, um das Material Icon Theme zu sehen.`n"
 'AGENTS.md'        = "# AGENTS`n`nHinweise fuer KI-Agenten (Demo).`n"
 'CLAUDE.md'        = "# CLAUDE`n`nHinweise fuer Claude Code (Demo).`n"
 'requirements.txt' = "requests`n"
}
foreach ($n in $files.Keys) { Set-Content -Path (Join-Path $ws $n) -Value $files[$n] -Encoding utf8 }

Write-Host "4/4 Aktiviere Icon-Theme in den Benutzereinstellungen ..." -ForegroundColor Cyan
$sf = Join-Path $env:APPDATA 'Code\User\settings.json'
New-Item -ItemType Directory -Force (Split-Path $sf) | Out-Null
if (Test-Path $sf) {
  $raw = Get-Content $sf -Raw
  if ($raw -match '"workbench\.iconTheme"\s*:') { $raw = $raw -replace '"workbench\.iconTheme"\s*:\s*"[^"]*"', '"workbench.iconTheme": "material-icon-theme"' }
  else { $raw = $raw -replace '\{', "{`n  `"workbench.iconTheme`": `"material-icon-theme`",", 1 }
  Set-Content $sf $raw -Encoding utf8
} else {
  Set-Content $sf "{`n  `"workbench.iconTheme`": `"material-icon-theme`"`n}`n" -Encoding utf8
}

Write-Host "Fertig. Oeffne den Workspace in VS Code ..." -ForegroundColor Green
code $ws
