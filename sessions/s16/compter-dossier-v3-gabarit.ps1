#!/usr/bin/env pwsh
# compter-dossier.ps1
# But : demander un dossier, puis compter ses fichiers
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
Write-Output "Compteur de fichiers"
$Dossier = Read-Host "Quel dossier"
if ($Dossier ___ "") {
  Write-Output "Erreur : le nom du dossier est ___"
  ___ 1
}
if (Test-Path "$Atelier/$Dossier") {
  $Nombre = (Get-ChildItem $Atelier/$Dossier).Count
  Write-Output "Nombre de fichiers dans $Dossier : $Nombre"
} else {
  Write-Output "Erreur : le dossier $Dossier n'existe pas"
  exit 1
}
