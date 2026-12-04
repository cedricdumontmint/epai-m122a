#!/usr/bin/env pwsh
# rapport-matin-cron.ps1
# But : afficher le rapport du matin pour Jerome (marche aussi sous cron)
# Auteur : Prénom Nom
# Date : 2026-12-21
$Nom = "Jerome"
$Dossier = "devis"
# Le nombre de fichiers du dossier, rangé dans une variable
$Nombre = (Get-ChildItem /srv/atelier/$Dossier).Count
Write-Output "Rapport du matin pour $Nom"
Write-Output "Date :"
Get-Date
Write-Output "Utilisateur : $(whoami)"
Write-Output "Dossier compte : $Dossier"
Write-Output "Nombre de fichiers : $Nombre"
