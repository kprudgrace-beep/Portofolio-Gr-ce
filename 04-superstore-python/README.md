# Analyse des ventes et de la rentabilité — Superstore (Python)

**Cours de programmation Python, Master 1 Mathématiques Appliquées et Statistiques, Université de Lille — projet de groupe, 2026.**

## Question

Quelles ventes rapportent, lesquelles font perdre de l'argent, et quel rôle jouent les remises dans la rentabilité d'une enseigne de distribution ?

## Données et préparation

Base Superstore, trois feuilles fusionnées : **Orders** (10 194 lignes de commande), **Returns** (800 lignes, 296 commandes retournées) et **People** (manager de chaque région). Période couverte : **2021-2024**, États-Unis et Canada (199 lignes canadiennes conservées).

Nettoyage, table par table avant les jointures : aucune valeur manquante ; 2 paires de lignes strictement identiques repérées et réduites à une seule ligne chacune (10 192 lignes finales) ; types vérifiés (dates en `datetime64`, code postal gardé en texte) ; contrôles de cohérence (aucune expédition avant commande, ventes et quantités positives, remises de 0 % à 80 %) ; environ 1 900 lignes à profit négatif conservées, car ce sont des ventes à perte réelles, pas des erreurs. Variables créées : année, mois, délai d'expédition, marge (profit / ventes) et classes de remise.

## Résultats

- **Croissance rentable** : les ventes passent d'environ 494 000 $ en 2021 à plus de 745 000 $ en 2024 (+51 %), le profit d'environ 51 700 $ à 95 900 $ (+86 %), marge stabilisée autour de 13 % à partir de 2022.
- **Concentration** : les 20 % de ventes les plus importantes représentent environ 78 % du chiffre d'affaires (analyse de Pareto).
- **Près d'une vente sur cinq à perte** : 18,6 % des lignes ont un profit négatif ; profit médian de 8,7 $ seulement, contre 28,7 $ en moyenne.
- **Le mobilier pèse sur la rentabilité** : Furniture vend 754 367 $ pour 19 707 $ de profit (marge 2,6 %), contre 17,4 % pour Technology et 17,2 % pour Office Supplies, qui réalisent ensemble plus de 93 % du profit. Les Tables perdent environ 17 800 $ malgré 208 000 $ de ventes.
- **Le seuil des remises** : jusqu'à 20 % de remise, les ventes restent rentables en moyenne (+24,6 $ par ligne à 20 %) ; à partir de 30 %, chaque ligne perd en moyenne de l'argent (−45,9 $ à 30 %, jusqu'à −310,7 $ à 50 %). 54,6 % des lignes Tables ont une remise de 30 % ou plus, pour 30 790 $ de pertes qui annulent leurs gains.
- **Géographie** : West et East réalisent 62 % des ventes et 70 % du profit ; Central pèse 22 % des ventes mais seulement 14 % du profit (marge 7,9 %), avec des remises supérieures à 20 % sur 27,7 % de ses lignes, contre 3,6 % dans West.

![Impact du taux de remise sur le profit moyen par commande](resultats/remises-profit.png)

*Profit moyen par ligne selon le taux de remise : rentable jusqu'à 20 %, déficitaire à partir de 30 %.*

![Profit par sous-catégorie](resultats/profit-sous-categories.png)

*Profit total par sous-catégorie, 2021-2024 : Tables, Bookcases et Supplies sont en perte.*

![Analyse de Pareto du chiffre d'affaires](resultats/pareto.png)

*Pareto : 20 % des ventes concentrent environ 78 % du chiffre d'affaires.*

## Ma contribution

- **Analyse de l'impact du taux de remise (Discount) sur la rentabilité** : identification du seuil critique de 30 % à partir duquel les ventes deviennent systématiquement déficitaires.
- **Focus sur la catégorie Furniture (mobilier)** : analyse par sous-catégorie mettant en évidence que les remises élevées sur les Tables (54,6 % des ventes) et les Bookcases (31,0 %) expliquent la majorité des pertes de la catégorie.
- **Recommandations et structuration** : formulation de pistes d'action prioritaires (plafonnement des remises) et relecture/synthèse des interprétations business.

## Outils et code

Python (pandas, matplotlib, seaborn), Google Colab. Le notebook complet, nettoyage puis analyse exploratoire avec lectures de chaque graphique, est dans [`code/notebook-superstore.ipynb`](code/notebook-superstore.ipynb).
