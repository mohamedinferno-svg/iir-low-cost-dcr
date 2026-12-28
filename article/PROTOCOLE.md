# Protocole, écrit avant de lancer les méthodes sur les nouveaux systèmes

- **Systèmes** : les 15 de `bancs.py` (B1 à B11 publiés, B12 à B15 filtres classiques d'ordre 6 et 8). Aucun ne sera retiré : tous les résultats sont rendus.
- **Règle commune** : bruit de mesure de RSB 40 dB sur la sortie (la MSE attendue a donc un plancher non nul, même si l'ordre est exact), coefficients dans [-2, 2], erreur d'arrondi permise 0,1, 30 exécutions, 20 000 évaluations par exécution et par méthode.
- **NSGA-II classique** : version du dossier, et version standard (tournoi, SBX eta=5, mutation polynomiale eta=100, 1/D) choisie parmi 8 réglages sur les 4 anciens exemples seulement (HV moyen 0,223 contre 0,202).
- **Critère « NSGA-II bon face à PSO »** : dans au moins la moitié des exécutions, le front de l'une des deux versions de NSGA-II contient un filtre de MSE <= 1,05 x la MSE médiane de PSO et de coût <= le coût médian de PSO.
- **Ordre** : passe 1 (PSO + BWO, NSGA-II) puis application du critère, puis passe 2 (Q-NSGA-II, DCR, moindres carrés + arrondi). Q-NSGA-II et DCR ne sont pas modifiés.
