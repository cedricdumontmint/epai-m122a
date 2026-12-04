#!/usr/bin/env pwsh
$Atelier = "/srv/atelier"
$Facture = $args[0]
if (Test-Path "$Atelier/factures/$Facture") {
  Write-Output "La facture $Facture existe"
} else {
  Write-Output "Erreur : la facture $Facture n'existe pas"
  exit 1
}
Write-Output "Controle termine"
