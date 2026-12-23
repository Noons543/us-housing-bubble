source("03_Zusammenhang.R")

pruefe <- function(name) {
  x <- read.csv(paste0("daten_roh/", name, ".csv"))
  d <- merge(daten[, c("observation_date", "d_preis")], x,
             by = "observation_date", all.x = TRUE)
  wert <- d[[name]]
  aend <- (wert / wert[vorjahr] - 1) * 100
  vor12 <- c(rep(NA, 12), 1:(nrow(d) - 12))
  c(heute = cor(d$d_preis, aend, use = "complete.obs"),
    vor_einem_Jahr = cor(d$d_preis, aend[vor12], use = "complete.obs"))
}

namen <- c(Einkommen = "A229RX0", Arbeitslosigkeit = "UNRATE",
           Baubeginne = "HOUST", Genehmigungen = "PERMIT",
           Fertigstellungen = "COMPUTNSA", Neubau_verkauft = "HSN1F",
           Neubau_angeboten = "HNFSUSNSA", Neubau_Monatsvorrat = "MSACSR",
           Inserate_neu = "NEWLISCOUUS", Inserate_aktiv = "ACTLISCOUUS")

round(t(sapply(namen, pruefe)), 2)
