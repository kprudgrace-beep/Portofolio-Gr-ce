# Évolution et déterminants de la dette des communes françaises (TER, Stata)

Travail d'Étude et de Recherche, Licence 3 MIASHS (option Mathématique, Économie et Finance), mai 2026.

## Question
Comment la dette des communes françaises a-t-elle évolué entre 2000 et 2024, et quelle est la contribution des dépenses d'investissement, des dotations de l'État et des caractéristiques territoriales (taille, densité, activité touristique) à leur niveau d'endettement ?

## Données
- Comptes individuels des communes (DGFiP) et comptes des communes de l'OFGL.
- Panel cylindré : **33 717 communes** observées de **2000 à 2024** (25 ans).
- Variable expliquée : dette par habitant, convertie en **euros constants de 2025** (déflatée par l'IPC) pour comparer les années à pouvoir d'achat constant.
- Explicatives : dépenses d'investissement, capacité d'autofinancement (CAF), impôts locaux, dotation globale de fonctionnement (DGF), dépenses de fonctionnement (toutes par habitant, en euros constants), population, caractère urbain/rural, commune touristique, appartenance à un EPCI.

## Méthode
- Analyse descriptive de la dette réelle par habitant : tendance 2000-2024 et disparités selon la taille, la densité et l'activité touristique.
- Modèle de panel à **effets fixes communaux** (choix guidé par le test de Hausman), qui identifie les effets à partir de la variation intra-commune dans le temps.
- La CAF étant potentiellement endogène (une dette élevée augmente les charges d'intérêts, qui réduisent la CAF, et réciproquement), elle est d'abord expliquée par les impôts locaux et la DGF, puis sa valeur prédite est introduite dans l'équation de la dette (approche en deux étapes).
- Contrôles préalables : matrice de corrélation, VIF, tests de comparaison de moyennes (urbain/rural, touristique/non touristique).

## Résultats descriptifs
- La dette réelle moyenne par habitant **baisse de 653 € en 2000 à 517 € en 2024** (−20,8 % en euros de 2025) ; la médiane passe de 485 € à 385 €. La hausse nominale de l'encours a donc été absorbée par l'inflation.
- Trajectoire en phases : hausse jusqu'à un pic de 672 € en 2008, baisse progressive ensuite (période de baisse de la DGF, 2014-2017), puis chute marquée après 2020 (inflation post-Covid et hausse des taux à partir de 2022).

![Évolution de la dette moyenne par habitant, 2000-2024](resultats/evolution-dette-par-habitant.png)

- **Taille** : en 2024, la dette moyenne par habitant des communes de plus de 100 000 habitants (1 023 €) est 2,2 fois celle des communes de moins de 250 habitants (461 €).
- **Densité** : en 2024, 641 € en moyenne pour les communes urbaines contre 483 € pour les communes rurales.
- **Tourisme** : en 2024, 891 € en moyenne pour les communes touristiques contre 500 € pour les autres.

## Résultats économétriques
Test de Hausman : rejet de l'hypothèse nulle au seuil de 1 % dans les deux équations, modèle à effets fixes retenu. Tous les coefficients ci-dessous sont significatifs au seuil de 1 %.

**Équation de la CAF** (815 957 observations, R² within = 0,14) : 1 €/habitant d'impôts locaux supplémentaire est associé à +0,31 € de CAF, 1 € de DGF à +0,43 €, et 1 € de charges de fonctionnement à −0,27 €. L'appartenance à un EPCI est associée à +12,2 € de CAF par habitant.

**Équation de la dette** (811 101 observations, R² within = 0,10) : 1 €/habitant de dépenses d'investissement supplémentaire est associé à +0,26 € de dette par habitant, tandis que 1 € de CAF prédite est associé à −0,57 € de dette. L'appartenance à un EPCI est associée à −14,6 € de dette par habitant.

Les trois hypothèses sont confirmées : l'investissement augmente l'endettement, les dotations le réduisent indirectement via la CAF, et les communes urbaines (+259 € en moyenne sur la période) et touristiques (+515 €) sont plus endettées que les autres (tests de Student, p < 0,01).

## Limites
- Le modèle à effets fixes n'identifie pas l'effet des caractéristiques invariantes dans le temps (densité, tourisme) : elles sont étudiées par comparaison de moyennes, pas en causalité.
- L'approche en deux étapes repose sur la validité des instruments (impôts locaux et DGF) pour la CAF ; leur exogénéité est argumentée mais reste une hypothèse.
- Les facteurs politiques (cycles électoraux, fragmentation) ne sont pas intégrés.
- Les comparaisons par strate décrivent des écarts de niveau, pas des effets causaux.

## Reproduire
`code/script.do` contient le nettoyage, le descriptif et les estimations. Les données brutes ne sont pas incluses : placer les bases DGFiP/OFGL dans un dossier `data/` et adapter les chemins en tête de script.
