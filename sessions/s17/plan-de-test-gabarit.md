# Plan de test : inventaire-photos

- Script testé : `inventaire-photos` (session 17)
- Auteur : …
- Date : …

**La règle de Léa** : une photo est « grosse » si elle pèse **plus de 4500 octets** (strictement plus : une photo de 4500 octets pile n'est pas grosse). Le script écrit une ligne par photo (il y a **8** photos), et une ligne `^ GROSSE` sous chaque photo grosse.

Règle d'or : les colonnes « Cas », « Essai » et « Attendu » s'écrivent **avant** de lancer le script. L'attendu se calcule avec le tableau des tailles (celui de l'exercice 3), **pas** avec le script.

| Cas | Essai (le seuil dans le script) | Attendu (écrit AVANT) | Obtenu (écrit APRÈS) | Verdict |
|-----|---------------------------------|-----------------------|----------------------|---------|
| 1. normal | `4500` | | | |
| 2. très haut | `10000` | | | |
| 3. très bas | `1000` | | | |

## Ce que j'ai trouvé

- Le cas le plus facile à prédire : …
- Si un cas est KO, mon changement (un seul) : …
- Après le test, j'ai remis le seuil à : …
