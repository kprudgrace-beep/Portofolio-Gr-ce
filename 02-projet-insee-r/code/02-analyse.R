base <- read.csv("base_finale.csv", header = TRUE, sep = ",")
View(base)
str(base)
colnames(base)#nom des colonnes
library(psych)
describe(base[,-1])
# Graphiques
plot(base$taux_pvt.total.i001,
     pch = 19,
     col = "violet",
     xlab = "Indice du département (ordre de la base)",
     ylab = "Taux de pauvreté (%)")

#les 5 départements ayant le taux le plus élevé
base[order(base$taux_pvt.total.i001, decreasing = TRUE)[1:5], c("Departement", "taux_pvt.total.i001")]

#Valeur aberrante
#Boîte à moustaches
boxplot(base$taux_pvt.total.i001, horizontal = TRUE,
        main = "")
boxplot.stats(base$taux_pvt.total.i001)$out

#Matrice des covariances 
cov_mat <- cov(base[, -1])
round(cov_mat, 2)

#Matrice des corrélations
cor_mat <- cor(base[, -1])
round(cor_mat, 2)
library(corrplot)
cor_plot <- cor_mat
noms_propres <- c("Taux pauvreté", "Niveau vie médian", "Prestations soc.",
                  "Taux chômage", "Emploi ESS", "Logements soc.",
                  "CO2 / pers-km", "Espér. vie H", "Agri. bio",
                  "Cambriolages", "GES transports")
colnames(cor_plot) <- noms_propres
rownames(cor_plot) <- noms_propres

#matrice colorée avec les valeurs chiffrées
corrplot(cor_plot, method = "color", type = "upper",
         addCoef.col = "black", number.cex = 0.65,
         tl.col = "black", tl.srt = 45, tl.cex = 0.8,
         diag = FALSE)

#Exemples de nuages de points avec droite de régression
#Afficher les deux graphiques côte à côte (1ligne et 2 colonnes)
par(mfrow = c(1, 2), mar = c(4.5, 4.5, 1.5, 1))

#Taux de pauvreté et poids des prestations sociales (because r = 0.81 plus forte corrélaton posi)
plot(base$poids_presta_sociale_revenu_dispo..i006, base$taux_pvt.total.i001,
     xlab = "Poids des prestations sociales (%)",
     ylab = "Taux de pauvreté (%)", pch = 19, col = "steelblue")
abline(lm(taux_pvt.total.i001 ~ poids_presta_sociale_revenu_dispo..i006, data = base),
       col = "red", lwd = 2)

#Taux de pauvreté et niveau de vie médian (r = -0.56)
plot(base$niveau_vie_median..i073, base$taux_pvt.total.i001,
     xlab = "Niveau de vie médian (€)",
     ylab = "Taux de pauvreté (%)", pch = 19, col = "steelblue")
abline(lm(taux_pvt.total.i001 ~ niveau_vie_median..i073, data = base),
       col = "red", lwd = 2)

#Tests de Pearson 
cor.test(base$taux_pvt.total.i001, base$poids_presta_sociale_revenu_dispo..i006)
cor.test(base$taux_pvt.total.i001, base$taux_chom_bit.total.i039)
cor.test(base$taux_pvt.total.i001, base$niveau_vie_median..i073)
#ACP
library(FactoMineR)
library(factoextra)
base_acp <- base[, -1]
rownames(base_acp) <- base[, 1] 
colnames(base_acp) <- c("Taux_pauvrete", "Niveau_vie", "Prestations_soc",
                        "Chomage", "Emploi_ESS", "Logements_soc",
                        "CO2_pers_km", "Esper_vie_H", "Agri_bio",
                        "Cambriolages", "GES_transports")

res.pca <- PCA(base_acp, scale.unit = TRUE, quanti.sup = 1, graph = FALSE) # quanti.sup = 1 : place le taux de pauvreté en variable illustrative

#Choix des axes
# Tableau des valeurs propres, pourcentages de variance et variance cumulée
round(res.pca$eig, 2)

# Graphique des valeurs propres
fviz_eig(res.pca, addlabels = TRUE, ylim = c(0, 50), main = "")

# Contributions des variables aux axes 1, 2 et 3 (la ligne rouge = contribution moyenne attendue)
fviz_contrib(res.pca, choice = "var", axes = 1, top = 10, title = "")
fviz_contrib(res.pca, choice = "var", axes = 2, top = 10, title = "")
fviz_contrib(res.pca, choice = "var", axes = 3, top = 10, title = "")

#Cercle de corrélation et contributions
# Cercle des corrélations sur les plans (F1, F2) et (F1, F3)
fviz_pca_var(res.pca, axes = c(1, 2),
             col.var = "cos2",
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),
             repel = TRUE, title = "")
fviz_pca_var(res.pca,
             axes = c(1, 3),
             col.var = "cos2",
             gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),
             repel = TRUE)


# Nuage des départements sur le plan (Axe 1, Axe 2)
p_ind <- fviz_pca_ind(res.pca,
                      col.ind = "cos2",
                      gradient.cols = c("#00AFBB", "#E7B800", "#FC4E07"),
                      repel = TRUE,
                      title = "")

ggsave("nuage_individus.png", plot = p_ind, width = 8, height = 8, dpi = 300)

#Regression linéaire
colnames(base) <- c("Département","Taux_pauvrete", "Niveau_vie", "Prestations_soc",
                        "Chomage", "Emploi_ESS", "Logements_soc",
                        "CO2_pers_km", "Esper_vie_H", "Agri_bio",
                        "Cambriolages", "GES_transports")
#Estimation du modèle linéaire
modele1 <- lm(Taux_pauvrete ~ Logements_soc + Prestations_soc + Chomage + Niveau_vie + Esper_vie_H,
              data = base)
summary(modele1)

#Vérification de la multicolinéarité (VIF)
library(car)
vif(modele)

#Modèle 2
modele2 <- lm(Taux_pauvrete ~ Logements_soc + Prestations_soc + Chomage + Esper_vie_H,
              data = base)
summary(modele2)
vif(modele2)

#Validation des hypothèses sur les résidus
library(lmtest)

# Normalité des résidus (Shapiro-Wilk : H0 = normalité)
shapiro.test(residuals(modele2))

# Homoscédasticité (Breusch-Pagan : H0 = variance constante)
bptest(modele2)

#Graphiques de diagnostic (linéarité, normalité, homoscédasticité, points influents)
par(mfrow = c(2, 2))
plot(modele2)
base[c(76, 94, 22, 30), ]

