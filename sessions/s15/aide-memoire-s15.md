## Planifier avec une ligne cron (session 15)

- `cron` est le … du serveur : il lance une commande à l'heure dite ; la liste de ses réveils s'appelle la … (crontab)
- Une ligne = « à cette … , lance cette … »
- Les cinq champs, dans l'ordre : … , … , … , … , …
- Le signe `*` veut dire : …
- Chaque jour à 7 h : `…` ; en semaine à 18 h 30 : `…` ; chaque minute (pour tester) : `…` ; le lundi à 7 h : `…`
- Pour installer le fichier `crontab-rapport.txt` : `…` ; pour lister : `…` ; pour tout retirer : `…`
- Je n'utilise pas `crontab -e` parce que : …

## Quand ça ne marche pas

- cron lance la commande sans … et dans un environnement presque …
- Dans la ligne, j'écris toujours le chemin … du script, par exemple : `…`
- L'affichage du script se perd, sauf si j'ajoute à la fin de la ligne : `…` (le journal de mon choix)
- Sous cron, `$USER` est … : dans `rapport-matin`, je le remplace par : `…`
- Avant de quitter, je retire mon essai : `…` ; je vérifie avec `crontab -l`, qui doit répondre : …
