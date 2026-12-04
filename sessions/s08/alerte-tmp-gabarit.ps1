#!/usr/bin/env pwsh
# alerte-tmp.ps1
# But : dire s'il y a trop de fichiers dans tmp
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
$Dossier = "tmp"
$Seuil = 5
$Nombre = (Get-ChildItem $Atelier/$Dossier).Count
if ($Nombre -___ $Seuil) {
  Write-Output "Alerte : $Nombre fichiers (seuil : $Seuil)"
} else {
  Write-Output "Assez de place : $___ fichiers"
___
Write-Output "Controle termine"
