#!/usr/bin/env pwsh
# rapport-titres.ps1
# But : un titre différent pour chaque partie du rapport
# Auteur : ___
# Date : ___
function Show-Titre {
  $Titre = $args[___]
  Write-Output "=== $Titre ==="
}
$Atelier = "/srv/atelier"
Show-Titre "Devis"
(Get-ChildItem $Atelier/devis).Count
Show-Titre "___"
(Get-ChildItem $Atelier/factures).Count
