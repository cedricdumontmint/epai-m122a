#!/usr/bin/env pwsh
# devine-boucle.ps1 : à lire AVANT de le lancer
foreach ($Article in "pain","lait","oeufs") {
  Write-Output "Dans le chariot : $Article"
}
Write-Output "Courses terminees"
