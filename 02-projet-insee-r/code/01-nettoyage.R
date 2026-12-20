data <- read.csv2("ODD_DEP.csv", header = TRUE, sep = ";", fileEncoding = "Windows-1252")
View(data)
unique(data$libgeo)

#nombre de d?partement
length(unique(data$libgeo))
##taux de pauvret? par d?partement en France m?tropolitaine: 96 d?partements
which(data$variable=="taux_pvt" & data$sous_champ=="total")
data_tx_pauv_total=data[which(data$variable=="taux_pvt"& data$sous_champ=="total"),]
data_tx_pauv_total
plot(sort(data_tx_pauv_total$A2021[1:96]))
datapropre=matrix(NA, nrow=101, ncol=703)
datapropre
rownames(datapropre)=unique(data$libgeo)
datapropre

#R?cup?ration de toutes les variables
vect_variables=paste(data$variable, data$sous_champ)
#nbre de variables dans  col variables = 242
length(unique(vect_variables))
#nbre de sous_champ  unique 280
#un sous champ vide pour les variables sans sous champ
#279 sous champs
length(unique(data$sous_champ))

#nbre de lignes avec sous champ=279*101=28179
71003-28179
#on devrait avoir 424 vraiables sans sous champs
#nbre total de variables
#nbre total de variable 276+424
#on commence ? r?cup?rer toutes les variables avec sous champ

View(data[which(data$variable=="pop")],)


vect_var_2=vector()
for (i in 1:dim(data)[1]){
  vect_var_2[i]=paste(data$variable[i], data$sous_champ[i], data$no_indic[i])
}

vect_var_2
View(data)

#nbre maximal de variables=703
dim(data)[1]/100
mat_Var=matrix(nrow=length(vect_var_2))
mat_Var[, 1]=vect_var_2
View(mat_Var)

colnames(datapropre)=unique(mat_Var[, 1])

View(datapropre)

data$new_data= paste(data$variable,data$sous_champ,data$no_indic,sep=";")
# 1. On s'assure d'abord que les noms de colonnes de datapropre et la clé de data utilisent le MÊME format (avec un espace)
# (Au lieu d'utiliser le séparateur ";" que vous aviez testé à la fin)
data$new_data <- paste(data$variable, data$sous_champ, data$no_indic)

# 2. On utilise une boucle pour remplir la matrice ligne par ligne (département par département)
for (dept in rownames(datapropre)) {
  
  # On extrait les lignes de 'data' correspondant au département actuel
  sous_data <- data[data$libgeo == dept, ]
  
  # On remplit la ligne correspondante dans 'datapropre' 
  # en faisant correspondre le nom de la colonne avec la clé 'new_data'
  datapropre[dept, sous_data$new_data] <- sous_data$A2021
}

# 3. Vérification du résultat
View(datapropre)

datapropre <- head(datapropre, -5)

# 1. On crée un vecteur logique pour marquer les colonnes à conserver
colonnes_a_garder <- c()

# 2. On parcourt le tableau colonne par colonne (de la 1ère à la dernière)
for (i in 1:ncol(datapropre)) {
  
  # On extrait la colonne courante
  colonne_actuelle <- datapropre[, i]
  
  # On vérifie si la colonne contient au moins un vide "" ou un NA
  contient_du_vide <- any(colonne_actuelle == "" | is.na(colonne_actuelle))
  
  # Si elle NE contient PAS de vide (le ! inverse la condition), on la marque à TRUE
  colonnes_a_garder[i] <- !contient_du_vide
}

# 3. On filtre le tableau d'origine en ne gardant que les colonnes marquées à TRUE
datapropre <- datapropre[, colonnes_a_garder]

datapropre <- data.frame(Departement = rownames(datapropre), datapropre, check.names = FALSE)
rownames(datapropre) <- NULL
View(datapropre)

#Choix des 11 variables  (1 variable Y + 10 explicatives quanti)
variables_choisies <- c(
  "Departement",                           
  "taux_pvt total i001",                   # Y  : Taux de pauvreté monétaire total (ODD 1)
  "niveau_vie_median  i073",                # X1 : Médiane du niveau de vie (ODD 1/10)
  "poids_presta_sociale_revenu_dispo  i006",# X2 : Prestations sociales dans le revenu (ODD 1)
  "taux_chom_bit total i039",              # X3 : Taux de chômage BIT total (ODD 8)
  "part_emp_ess  i050a",                    # X4 : Part de l'emploi dans l'ESS (ODD 8)
  "part_pls  i079a",                        # X5 : Part des logements sociaux (ODD 11)
  "co2_pers_km_g lt i095b",                 # X6 : Émissions CO2/km navettes (ODD 9)
  "esper_vie homme i018",                   # X7 : Espérance de vie des hommes (ODD 3)
  "agribio_surf certif i007b",              # X8 : Surfaces certifiées en Bio (ODD 2)
  "infrac_tx_cambriolages  i131h",          # X9 : Taux de cambriolages (ODD 16)
  "ges_emission transports i093a"           # X10: Émissions GES du secteur des transports (ODD 13)
)
base_finale <- datapropre[, variables_choisies]
View(base_finale)
getwd()
write.csv(base_finale, "base_finale.csv", row.names = FALSE)

