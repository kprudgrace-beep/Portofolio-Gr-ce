# Déterminants de la performance académique des étudiants de l'ENEAM (mémoire de licence)

Mémoire de fin de formation pour l'obtention de la licence professionnelle en Statistiques, option Économique et Sectorielle, École Nationale d'Économie Appliquée et de Management (ENEAM), Université d'Abomey-Calavi (Bénin), année académique 2024-2025.

## Question
Quels facteurs déterminent l'obtention de la licence dans la durée réglementaire de trois ans chez les étudiants de l'ENEAM ?

## Données
- Cohorte d'étudiants entrés en première année en 2021-2022 et suivis jusqu'en 2023-2024 : **742 étudiants**, 8 filières (GBA, GCO, GFC, GRH, GTL, IG, PLAN, STAT).
- Base construite à partir des fichiers administratifs de l'école (inscriptions, résultats, statuts), la variable de réussite ayant été reconstituée manuellement à partir des résultats annuels.
- Variable expliquée : obtention de la licence en 3 ans (60 % de la cohorte).
- Explicatives : sexe, classe d'âge, filière, statut (boursier, semi-boursier, non boursier).

## Méthode
- Analyse descriptive univariée et bivariée, tests du Khi² d'indépendance.
- Analyse des Correspondances Multiples (ACM) pour dégager les profils d'étudiants associés à la réussite ou à l'échec.
- Régression logistique binaire (odds ratios), validation par test du rapport de vraisemblance, test d'ajustement de Pearson et courbe ROC.
- Traitements sous Excel (base et graphiques), RStudio (analyse factorielle) et Stata 17 (économétrie).

## Résultats
- 60 % des étudiants obtiennent leur licence en trois ans ; les étudiantes réussissent davantage que les étudiants (64 % contre 55 %).
- Fortes disparités entre filières : 75 % de réussite en Statistique et 69 % en Planification, contre 45 % en Informatique de Gestion, filière qui concentre pourtant 22 % des effectifs.

![Taux de réussite](resultats/taux-reussite-par-filiere.png)

- Régression logistique (modèle globalement significatif, test LR p < 0,001 ; ajustement de Pearson p = 0,73) : toutes choses égales par ailleurs, les étudiants masculins ont une cote de réussite de 0,63 fois celle des étudiantes (p = 0,005), les non-boursiers de 0,46 fois celle des boursiers (p < 0,001), et les étudiants en Informatique de Gestion de 0,57 fois celle de la filière de référence GBA (p = 0,033). L'âge n'est pas significatif.
- Pouvoir prédictif modéré : AUC = 0,653, taux de bonne classification de 62,9 %, ce qui suggère des facteurs non observés (motivation, qualité de l'encadrement, conditions d'étude).
- Recommandations : revoir l'orientation et l'encadrement en Informatique de Gestion, réévaluer le statut de semi-boursier, dispositifs d'appui ciblés.

## Limites
- Peu de variables explicatives disponibles dans les fichiers administratifs : pas de mesures de l'assiduité, du niveau initial ou des conditions de vie.
- Une seule cohorte, dans un seul établissement : les résultats décrivent l'ENEAM et ne se généralisent pas directement.
