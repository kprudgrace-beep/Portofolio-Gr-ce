* TER — Évolution et déterminants de la dette des collectivités locales françaises
* Script Stata d'analyse (nettoyage, descriptif, panel à effets fixes, équation CAF puis dette)
* Les chemins de fichiers sont à adapter : placer les bases dans un dossier data/
* Données non incluses dans ce dépôt.
*
 import excel "data/Base finale.xlsx",
  local numvars fdette fprod fdgf fimpo1 fcharge frecinv femp fdepinv fcaf fannu dette prod dgf impo1 charge recinv emp depinv annu caf

foreach v of local numvars { 
    replace `v' = subinstr(`v', " ", "", .)
    replace `v' = subinstr(`v', ",", ".", .)
    destring `v', replace force}

describe `numvars'

summarize `numvars'

generate urbain = (Rurale_Urbain == "Urbain")
label variable urbain "Commune urbaine (=1)"

generate montagne = (Montagneuse == "Oui")

generate touristique = (Touristique == "Oui")

label define binaire 0 "Non" 1 "Oui"
label values urbain binaire
label values montagne binaire
label values touristique binaire
describe

drop if fdette  < 0
drop if dette   < 0
drop if fdepinv < 0
drop if femp    < 0
drop if fprod   < 0
drop if fcharge < 0
drop if fdgf    < 0
drop if fannu   < 0
drop if depinv  < 0
drop if emp     < 0
drop if prod    < 0
drop if charge  < 0
drop if dgf     <0
drop if recinv  < 0
drop if annu    < 0

summarize fdette fdepinv femp fprod fcharge fdgf fannu dette depinv emp prod charge dgf recinv annu

save "communes_2000_2024.dta", replace

bysort CodeINSEE: egen n_years = count(an)
tabulate n_years

bysort CodeINSEE: egen max_years = max(n_years)
keep if max_years == 25
drop max_years

xtset CodeINSEE Année

use "data/Ratio IPC.dta"
use "data/communes_2000_2024.dta"

merge m:1 Année using "data/Ratio IPC.dta", keepusing(Ratios) nogen
drop if Année==2025

gen fdette_réel = fdette * Ratios
gen fprod_réel=fprod*Ratios
gen fdgf_réel=fdgf*Ratios
gen fimpo1_réel= fimpo1*Ratios
gen fcharge_réel= fcharge*Ratios
gen frecinv_réel=frecinv*Ratios
gen fepinv_réel = fdepinv*Ratios
gen fcaf_réel = fcaf * Ratios

rename nomsst strate
rename pop population
drop montagne

summarize fdette_réel if Année == 2000, detail
summarize fdette_réel if Année == 2024, detail

*Boxplot
* Boîte à moustaches par année
graph box fdette_réel, over(Année, label(angle(45))) ///
    ytitle("Dette réelle par habitant (euros de 2025)")
graph export "Boites_à_moustache_par_année.png", replace width(2000)
* Ou par strate de population
graph box fdette_réel, over(strate, sort(1) label(angle(45))) ///
    ytitle("Dette réelle par habitant (euros de 2025)")
graph export "Boites_à_moustache_par_strate.png", replace width(2000)

*Graphes
preserve
collapse (median) fdette_median = fdette_réel, by(Année)
twoway line fdette_median Année,
restore
graph export "evolution_fdette__mediane.png", replace width(2000)

preserve
collapse (mean) fdette_moyenne = fdette_réel, by(Année)
twoway line fdette_moyenne Année,
restore
graph export "evolution_fdette_moyenne.png", replace width(2000)

*Tableaux 
tabstat fdette_réel if Année==2000, stats(mean median max n)
tabstat fdette_réel if Année==2024, stats(mean median max n)

tabstat fdette_réel if Année==2000, by(strate) stats(mean)
tabstat fdette_réel if Année==2024, by(strate) stats(mean)

tabstat fdette_réel if Année==2000, by(Rurale_Urbain) stats(mean)
tabstat fdette_réel if Année==2024, by(Rurale_Urbain) stats(mean)

tabstat fdette_réel if Année==2000, by(Touristique) stats(mean)
tabstat fdette_réel if Année==2024, by(Touristique) stats(mean)

* Vérifier le nombre d'observations par année
tab Année

* Vérifier la moyenne par année
tabstat fdette_réel, by(Année) stats(mean median n)

merge m:1 Année CodeINSEE using "data/EPCI.dta", keepusing(siren_epci)

drop if _merge == 2
drop _merge

gen Appartient_EPCI = (siren_epci != .)


rename fepinv_réel fdepinv_réel
*Matrice de corrélation 

* Affichage avec étoiles de significativité
pwcorr fdepinv_réel fdgf_réel fimpo1_réel fcharge_réel fcaf_réel population, star(0.05)

* Export en LaTeX
estpost correlate fdepinv_réel fdgf_réel fimpo1_réel fcharge_réel fcaf_réel population, matrix
esttab using "correlation_matrix.tex", replace ///
    unstack not noobs compress ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    label ///
    title("Matrice de corrélation des variables explicatives") ///
    addnote("Note: * p<0.10, ** p<0.05, *** p<0.01")

* Test de multicolinéarité (VIF)
* Avec toutes les variables
reg fdette_réel fdepinv_réel fdgf_réel fimpo1_réel fcharge_réel fcaf_réel population i.Appartient_EPCI i.densité i.Num_Touristiq
vif


* --- Modèle 1 (étape 1 : équation de la CAF) ---
xtreg fcaf_réel fimpo1_réel fdgf_réel fcharge_réel population ///
    i.densité i.Num_Touristiq i.Appartient_EPCI, fe
estimates store fe1

xtreg fcaf_réel fimpo1_réel fdgf_réel fcharge_réel population ///
    i.densité i.Num_Touristiq i.Appartient_EPCI, re
estimates store re1

hausman fe1 re1

* --- Modèle 2 (étape 2 : équation de la dette) ---
xtreg fdette_réel fdepinv_réel fcaf_réel population ///
    i.densité i.Num_Touristiq i.Appartient_EPCI, fe
estimates store fe2

xtreg fdette_réel fdepinv_réel fcaf_réel population ///
    i.densité i.Num_Touristiq i.Appartient_EPCI, re
estimates store re2

hausman fe2 re2


*Estimations
* Estimer le modèle 1
xtreg fcaf_réel fimpo1_réel fdgf_réel fcharge_réel population ///
    i.Appartient_EPCI, fe
estimates store fe1

* Sauvegarder les valeurs prédites
predict fcaf_t, xb

*Étape 2 — Utiliser fcaf_hat dans le modèle 2

xtreg fdette_réel fdepinv_réel fcaf_t population ///
    i.Appartient_EPCI, fe
estimates store fe2
	
esttab fe1 fe2 using "modeles_principaux.tex", replace ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    label nonotes collabels(none) ///
    mtitles("Équation CAF" "Équation Dette") ///
    title("Estimation par effets fixes") ///
    addnote("Note : * p<0,10, ** p<0,05, *** p<0,01.")
	
*Test de Student
*communes urbaines vs rurales
ttest fdette_réel, by(densité)
*communes touristiques vs non touristiques
ttest fdette_réel, by(Num_Touristiq)

preserve
collapse (mean) fdette_moyenne = fdette , by(Année)
twoway line fdette_moyenne Année,
restore
graph export "evolution_fdette.png", replace width(2000)

* ── Modèle 1 : Équation CAF ──────────────────────────────────
estadd local fe "Oui", replace : fe1
esttab fe1 using "modele_caf.tex", replace ///
    b(4) se(4) ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    label nonotes collabels(none) booktabs ///
    mtitles("Équation CAF") ///
    title("Estimation par effets fixes – CAF") ///
    stats(fe N N_g r2_within r2_between r2_overall, ///
        labels("Effets fixes ind." "Observations" "Nb. groupes" ///
               "R² Within" "R² Between" "R² Overall")) ///
    addnote("Note : * p<0,10, ** p<0,05, *** p<0,01.")

* ── Modèle 2 : Équation Dette ────────────────────────────────
estadd local fe "Oui", replace : fe2
esttab fe2 using "modele_dette.tex", replace ///
    b(4) se(4) ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    label nonotes collabels(none) booktabs ///
    mtitles("Équation Dette") ///
    title("Estimation par effets fixes – Dette") ///
    stats(fe N N_g r2_within r2_between r2_overall, ///
        labels("Effets fixes ind." "Observations" "Nb. groupes" ///
               "R² Within" "R² Between" "R² Overall")) ///
    addnote("Note : * p<0,10, ** p<0,05, *** p<0,01.")
