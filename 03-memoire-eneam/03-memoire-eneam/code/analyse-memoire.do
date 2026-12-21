* ============================================================
* Déterminants de la performance académique des étudiants de l'ENEAM
* Mémoire de licence professionnelle en Statistiques (2024-2025)
* Analyse descriptive, tests du Khi2 et régression logistique (Stata)
* L'ACM a été réalisée sous RStudio.
* ============================================================

use "Base finale.dta", clear   // base construite à partir des fichiers administratifs de l'ENEAM (non fournie)
encode Sexe, gen(sexe_num)
encode Statut, gen(Stb_num)
encode Filière, gen(Filière_num)
encode Classedâge, gen(Classe_age)


***Analyse descriptive***

**Univariée**
tab Sexe
tab Filière
tab Statut
sum Âge
tab Nb_L1
sum Nb_L1
tab Nb_L2
sum Nb_L2
tab Nb_L3
sum Nb_L3
tab Résultat


**Bivariée (tableau croisé + test de khi-deux)**

*Sexe vs Réussite*
tab Sexe Résultat, chi2 row
*Filière vs Réussite*
tab Filière Résultat, chi2 row
*Âge vs Réussite*
tab Classedâge Résultat, chi2 row
*Statut bouriser vs Réussite*
tab Statut Résultat, chi2 row



***Analyse économétrique : Régression logistique***

*Estimation des déterminants de la performance*

logit Résultat i.Classe_age i.sexe_num i.Filière_num i.Stb_num
outreg2 using modèle.xls, excel ctitle(modele_R) dec(3)


*Estimation des Odd Ratio*

logit Résultat i.Classe_age i.sexe_num i.Filière_num i.Stb_num, or
outreg2 using myfile4.xls, excel ctitle(modele_R) dec(3)



*Table de prédiction*
logit Résultat i.Classe_age i.sexe_num i.Filière_num i.Stb_num, or
lstat

*Qualité de l'ajustement*
logit Résultat i.Classe_age i.sexe_num i.Filière_num i.Stb_num, or
estat gof
lroc
