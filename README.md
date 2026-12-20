# Analyse et modélisation de la pauvreté des départements français (R)

Projet séminaire d'intégration, Master 1 Mathématiques Appliquées et Statistiques (parcours MIASHS — Modélisation de données), Université de Lille, novembre 2026.

## Question
Quels facteurs expliquent les disparités du taux de pauvreté monétaire entre les départements français ?

## Données
- Indicateurs départementaux des Objectifs de Développement Durable (ODD) publiés par l'Insee : fichier brut de 71 003 lignes, 150 indicateurs, 101 départements, 1954-2025.
- Périmètre retenu : **2021** (année la plus récente complète pour le taux de pauvreté), **96 départements de France métropolitaine**, 11 variables quantitatives après restructuration du format long en format large et suppression des séries incomplètes.
- Variable expliquée : taux de pauvreté monétaire au seuil de 60 % du niveau de vie médian (moyenne 14,9 %, de 9,1 % à 28,4 %).
- Explicatives : niveau de vie médian, poids des prestations sociales, taux de chômage BIT, part de l'ESS, part de logements sociaux, cambriolages, espérance de vie des hommes, agriculture biologique, émissions de GES des transports, CO2 des navettes domicile-travail.

## Méthode
1. **Descriptif** : distributions, corrélations de Pearson avec tests de significativité.
2. **ACP normée** sur les indicateurs explicatifs, taux de pauvreté en variable illustrative, pour dégager les profils départementaux.
3. **Régression linéaire multiple** sur les variables retenues à l'issue de l'ACP, avec contrôle de la multicolinéarité (VIF) et diagnostics sur les résidus (Breusch-Pagan, Shapiro-Wilk, distance de Cook).

## Résultats
- La Seine-Saint-Denis (28,4 %) est une valeur extrême isolée (critère de Tukey), 7,2 points au-dessus du département suivant (Pyrénées-Orientales, 21,2 %).
- Corrélations les plus fortes avec la pauvreté : poids des prestations sociales (r = 0,81), taux de chômage (r = 0,75), niveau de vie médian (r = −0,56), toutes significatives au seuil de 1 %. Les indicateurs environnementaux sont quasi décorrélés (|r| ≤ 0,12).

![Matrice des corrélations](resultats/matrice-correlations.png)

- **ACP** : 3 axes retenus (critères du coude et de Kaiser), 76,4 % de l'inertie. F1 oppose départements urbains denses et ruraux ; F2 est l'axe de vulnérabilité socio-économique (prestations sociales, chômage, pauvreté) ; F3 capte l'agriculture biologique. Quatre profils ressortent, de la Seine-Saint-Denis (urbain, forte pauvreté) à Paris/Hauts-de-Seine (urbain, haut niveau de vie), en passant par l'Aisne (rural, forte pauvreté) et le Cantal (rural, faible chômage).

![Projection des départements sur le plan factoriel](resultats/acp-departements.png)

- **Régression** (après retrait du niveau de vie médian, VIF de 10,87 pour les prestations sociales) : R² ajusté = 0,72. Toutes choses égales par ailleurs, +1 point de chômage est associé à +0,62 point de pauvreté (p < 0,001) et +1 point de poids des prestations sociales à +1,85 point (p < 0,001) — effet de causalité inverse : les départements pauvres versent mécaniquement plus de prestations. La part de logements sociaux n'a pas d'effet propre significatif (p = 0,39).
- Diagnostics : homoscédasticité validée (Breusch-Pagan, p = 0,44) ; normalité rejetée (Shapiro-Wilk, p = 0,001) à cause de quelques départements atypiques (Paris, Seine-Saint-Denis, Creuse, Haute-Corse), sans point dépassant le seuil critique de Cook.

## Limites
- Coupe transversale sur une seule année (2021) et 96 observations : les associations ne sont pas causales, et l'endogénéité (prestations sociales) est discutée mais non instrumentée.
- Prolongements envisagés : données de panel, estimation robuste aux valeurs extrêmes.

## Reproduire
`code/01-nettoyage.R` construit la base départementale 2021 à partir du fichier ODD de l'Insee ; `code/02-analyse.R` enchaîne descriptif, ACP (FactoMineR, factoextra) et régression (car, lmtest). Les données brutes ne sont pas incluses.
