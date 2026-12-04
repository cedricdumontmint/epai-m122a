#!/usr/bin/env pwsh
# compter-dossier.ps1
# But : compter les fichiers du dossier donné au lancement
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
# Le dossier donné au lancement, rangé dans une variable
$Dossier = $args[___]
$Nombre = (Get-ChildItem $Atelier/$___).Count
Write-Output "Compteur de fichiers"
Write-Output "Dossier : $___"
Write-Output "Nombre de fichiers : $___"
