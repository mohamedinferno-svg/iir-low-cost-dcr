# Protocole, écrit avant toute synthèse

**Question.** Le gain mesuré par le modèle de coût se retrouve-t-il en LUT après synthèse, sachant que l'outil simplifie déjà les multiplications par une constante ?

**Systèmes.** Les 15 de `nouveaux-bancs/` (B1 à B15), sans tri. Aucun nouveau calcul d'optimisation : on reprend les fronts enregistrés (`p1.pkl`, `p2.pkl`, 30 exécutions).

**Méthodes.** PSO + BWO, NSGA-II du dossier, NSGA-II standard (SBX), moindres carrés + arrondi, Q-NSGA-II, DCR.

**Précision égale.** Trois plafonds de MSE par système :
- `PSO` : 1,05 x la MSE médiane de PSO ;
- `NSGA` : 1,05 x la meilleure MSE médiane des deux NSGA-II ;
- `fin` : 1,05 x la meilleure MSE connue.

Dans tous les cas, erreur d'arrondi permise 0,1 pour |x| <= 100 (contrainte déjà utilisée).

**Choix du filtre.** Pour chaque méthode et plafond : dans chaque exécution, le filtre de plus petit coût *modèle* sous le plafond ; puis, parmi les exécutions qui y arrivent, celle de coût médian (médiane basse). Il faut au moins 10 exécutions sur 30, sinon la case reste vide. Le choix n'utilise jamais les LUT.

**Circuit.** Forme directe, un échantillon par cycle, largeurs du modèle BWO (IBx+fx, IBz+fz, V), produits arrondis à V bits. Trois écritures :
- `const` : constantes écrites `x * constante` (l'outil simplifie comme il sait) ;
- `csd` : décalages et additions explicites, chiffres signés canoniques (proche de ce que fait un bon outil) ;
- `prog` : coefficients sur des entrées, multiplieurs complets (la situation que décrit le modèle de coût).

**Outil.** Yosys `synth_xilinx -family xc7 -nodsp -noiopad`, mesure principale : estimation de LUT. Ce n'est pas Vivado.

**Indicateurs.** Rapport de LUT DCR / autre méthode et Q-NSGA-II / autre méthode, à côté du même rapport de coût modèle ; médiane sur les systèmes, et nombre de systèmes où le gain disparaît. Tous les systèmes sont rendus.

**Vérification.** Sorties du Verilog comparées, échantillon par échantillon, à un modèle Python en entiers ; erreur face au filtre idéal comparée à 0,1.
