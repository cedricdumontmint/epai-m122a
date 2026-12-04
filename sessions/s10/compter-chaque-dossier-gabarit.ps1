#!/usr/bin/env pwsh
# compter-chaque-dossier.ps1
# But : compter les fichiers de chaque dossier de l'atelier
# Auteur : ___
# Date : ___
$Atelier = "/srv/atelier"
foreach ($___ in "devis","factures","photos",___,"scans","tmp") {
  $Nombre = (Get-ChildItem $Atelier/$Dossier).Count
  Write-Output "$___ : $Nombre"
___
