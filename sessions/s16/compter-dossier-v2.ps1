#!/usr/bin/env pwsh
# compter-dossier.ps1
# But : demander un dossier, puis compter ses fichiers
# Auteur : Prénom Nom
# Date : 2027-01-11
$Atelier = "/srv/atelier"
Write-Output "Compteur de fichiers"
$Dossier = Read-Host "Quel dossier"
if (Test-Path "$Atelier/$Dossier") {
  $Nombre = (Get-ChildItem $Atelier/$Dossier).Count
  Write-Output "Nombre de fichiers dans $Dossier : $Nombre"
} else {
  Write-Output "Erreur : le dossier $Dossier n'existe pas"
  exit 1
}
