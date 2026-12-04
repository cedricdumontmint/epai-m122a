# installer-gabarit.ps1 : les cinq gestes pour installer un script
# À compléter, puis à TAPER ligne par ligne dans le terminal.
# (Ne le lancez pas comme un script : un script ne peut pas changer le PATH de votre fenêtre.)
# 1. créer le dossier des outils
mkdir ~/___
# 2. copier le script, sans l'extension .ps1
cp ~/travaux/s04/bonjour.ps1 ~/bin/___
# 3. donner le droit d'exécution
chmod ___ ~/bin/bonjour
# 4. ajouter ~/bin devant le PATH de cette fenêtre
$env:PATH = "___:" + $env:PATH
# 5. se placer ailleurs, puis lancer par son nom
Set-Location ___
___
