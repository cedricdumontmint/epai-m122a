#!/usr/bin/env pwsh
# compter-dossier.ps1
# But : demander un dossier, puis compter ses fichiers
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
Write-Output "Compteur de fichiers"
$Dossier = ___ "Quel dossier"
if (Test-Path "$Atelier/$___") {
  $Nombre = (Get-ChildItem $Atelier/$___).Count
  Write-Output "Nombre de fichiers dans $Dossier : $___"
} else {
  Write-Output "Erreur : le dossier $___ n'existe pas"
  exit 1
___
