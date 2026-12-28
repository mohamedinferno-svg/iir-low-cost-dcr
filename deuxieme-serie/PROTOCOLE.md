# Deuxième série : protocole écrit avant les calculs (2026-12-24)

**Question.** Existe-t-il d'autres systèmes où NSGA-II bat PSO et où DCR bat Q-NSGA-II ?

**Systèmes (`bancs.py`).** Plan complet, sans choix à la main : 4 familles (Butterworth, Tchebychev I 0,5 dB, Tchebychev II 40 dB, elliptique 0,5/40 dB) x 4 types (passe-bas et passe-haut de coupure 0,4 ; passe-bande et coupe-bande 0,3-0,6) x ordre du système 6 ou 8 x modèle réduit de 1 ou 2 ordres = 64 systèmes. Tous sont rendus. Seul essai fait avant ce protocole : une exécution de chronométrage sur C1, C25 et C49, dont les résultats n'ont pas été regardés.

**Réglages.** Ceux de la première série, sans changement : bruit 40 dB, coefficients dans [-2, 2], E = 0,1, 20 000 évaluations. NSGA-II : la version standard seulement (la meilleure des deux) ; celle de 2023 est omise pour le temps de calcul.

**Conditions, sur les médianes.**
- A, « NSGA-II bat PSO » : même critère que la première série. Dans au moins la moitié des exécutions, le front contient un filtre de MSE <= 1,05 x la MSE médiane de PSO et de coût <= le coût médian de PSO.
- B, « DCR bat Q-NSGA-II » : hypervolume moyen de DCR supérieur ET coût médian de DCR plus bas d'au moins 5 % à MSE <= 1,05 J*.
- B+, « largement » : même chose avec au moins 10 %.
- On rend aussi le nombre de systèmes où Q-NSGA-II gagne de 5 % ou plus, et les coûts à 2 J*.

**Étapes.**
1. Sélection : 64 systèmes, 10 exécutions (graines 0 à 9).
2. Confirmation : les systèmes qui remplissent A et B sont relancés avec 30 nouvelles graines (100 à 129). Seuls les chiffres de la confirmation comptent pour eux, et ceux qui échouent sont signalés.

## Correction, écrite après l'étape 1 et avant toute relance

**Défaut trouvé.** La limite [-2, 2] des coefficients n'était pas appliquée de la même façon : PSO, NSGA-II et DCR la respectent, mais les moindres carrés (donc LS + arrondi et les points de départ de Q-NSGA-II) peuvent en sortir. Sur plusieurs passe-bas, l'optimum est hors de cette limite et DCR ne pouvait pas l'atteindre. La première série (B1 à B15) n'est pas touchée : aucun filtre rendu n'y dépasse 2.

**Règle.** Tout système où au moins une méthode a rendu un coefficient de valeur absolue > 2 est relancé pour les cinq méthodes, avec la même limite [-R, R] partout. R est la plus petite puissance de 2 qui contient tous les coefficients rendus à l'étape 1. Les populations initiales de PSO et NSGA-II restent tirées dans [-2, 2] (sinon presque aucun tirage n'est stable). Mêmes graines, rien d'autre ne change. Les résultats de l'étape 1 de ces systèmes sont remplacés et gardés dans le dossier.

## Ajout après l'étape 2

C18, C23 et C51 confirment B (DCR bat Q-NSGA-II) mais pas A (NSGA-II bat PSO). Les quatre autres systèmes où A était vraie à l'étape 1 (C61 à C64) ont donc aussi été relancés avec les graines 100 à 129. Cet ajout n'était pas prévu au départ.
