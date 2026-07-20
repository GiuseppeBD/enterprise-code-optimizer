# Installa/aggiorna il collegamento delle skill in questo repo dentro ~/.claude/skills
# su Windows, tramite directory junction (non richiede permessi da amministratore).
#
# Uso: apri PowerShell nella cartella del repo (o ovunque) ed esegui:
#   .\install.ps1

$ErrorActionPreference = "Stop"

$repoRoot = $PSScriptRoot
$skillsDir = Join-Path $env:USERPROFILE ".claude\skills"

if (-not (Test-Path $skillsDir)) {
    New-Item -ItemType Directory -Path $skillsDir -Force | Out-Null
}

Get-ChildItem -Path $repoRoot -Directory | ForEach-Object {
    $skillName = $_.Name
    $target = $_.FullName
    $linkPath = Join-Path $skillsDir $skillName

    if (Test-Path $linkPath) {
        $existing = Get-Item $linkPath
        if ($existing.LinkType -eq "Junction") {
            Remove-Item $linkPath -Force
        } else {
            Write-Warning "Salto '$skillName': '$linkPath' esiste gia' e non e' una junction creata da questo script. Rimuovila manualmente se vuoi sostituirla."
            return
        }
    }

    New-Item -ItemType Junction -Path $linkPath -Target $target | Out-Null
    Write-Host "Collegata: $linkPath -> $target"
}
