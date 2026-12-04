#!/usr/bin/env pwsh
$Atelier = "/srv/atelier"
$Dossier = $args[0]
$Nombre = (Get-ChildItem $Atelier/$Dossier).Count
Write-Output "Maison : $HOME"
Write-Output "Dossier : $Dossier"
Write-Output "Nombre : $Nombre"
$Dossier = "devis"
Write-Output 'Autre : $Dossier'
Write-Output "Autre : $Dossier"
