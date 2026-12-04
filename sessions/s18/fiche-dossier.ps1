#!/usr/bin/env pwsh
$Atelier = "/srv/atelier"
$Dossier = $args[0]
if (Test-Path "$Atelier/$Dossier") {
  $Nombre = (Get-ChildItem "$Atelier/$Dossier").Count
  Write-Output "Fiche : $Dossier"
  Write-Output "Contient $Nombre fichiers"
} else {
  Write-Output "Erreur : $Dossier est introuvable"
  exit 1
}
