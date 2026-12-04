#!/usr/bin/env pwsh
# verifier-dossier.ps1
# But : dire si un dossier de l'atelier existe
# Auteur : Prénom Nom
# Date : 2026-12-07
$Atelier = "/srv/atelier"
$Dossier = $args[0]
if (Test-Path "$Atelier/$Dossier") {
  Write-Output "Le dossier $Dossier existe"
} else {
  Write-Output "Erreur : le dossier $Dossier n'existe pas"
  exit 1
}
Write-Output "Fin du script"
