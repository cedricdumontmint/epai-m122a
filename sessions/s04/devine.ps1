#!/usr/bin/env pwsh
# devine.ps1 : à lire AVANT de le lancer
Write-Output "Atelier Dubois"
# Write-Output "Bonne journée"
(Get-ChildItem /srv/atelier/notes).Count
whoami
