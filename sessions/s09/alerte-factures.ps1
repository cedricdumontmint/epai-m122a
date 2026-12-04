#!/usr/bin/env pwsh
$Atelier = "/srv/atelier"
$Dossier = "factures"
$Seuil = 6
$Nombre = (Get-ChildItem $Atelier/$Dossier).Count
if ($Nombre -gt $Seuil) {
  Write-Output "Alerte : $Nombre factures (seuil : $Seuil)"
} else {
  Write-Output "Assez de place : $Nombre factures"
}
Write-Output "Controle termine"
