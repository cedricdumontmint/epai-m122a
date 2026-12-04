#!/usr/bin/env pwsh
$Atelier = "/srv/atelier"
foreach ($Scan in "badge","facture","plan","permis") {
  Write-Output "Scan : $Scan"
  $Fichier = "$Atelier/scans/$Scan.pdf"
  if (Test-Path $Fichier) {
    Write-Output "  -> arrive"
  }
}
Write-Output "Controle termine"
