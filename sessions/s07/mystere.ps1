#!/usr/bin/env pwsh
# mystere.ps1 : ne l'ouvrez qu'après l'avoir lancé
$Dossier = "notes"
$Nombre = (Get-ChildItem /srv/atelier/$Dossier).Count
Write-Output "Bonjour"
Write-Output "Nombre de fichiers : $Nombre"
Write-Output "Au revoir"
