#!/usr/bin/env pwsh
# rapport-matin.ps1
# But : afficher le rapport du matin pour Jerome
# Auteur : ___
# Date : ___
$Nom = "___"
$Dossier = "___"
# Le nombre de fichiers du dossier, rangé dans une variable
$Nombre = (Get-ChildItem /srv/atelier/$___).Count
Write-Output "Rapport du matin pour $___"
Write-Output "Date :"
Get-Date
Write-Output "Utilisateur : $env:___"
Write-Output "Dossier compte : $___"
Write-Output "Nombre de fichiers : $___"
