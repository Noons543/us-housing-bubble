source("02_prices.R")

zins <- read.csv("daten_roh/MORTGAGE30US.csv")
zins$observation_date <- paste0(substr(zins$observation_date, 1, 7), "-01")
zins <- aggregate(MORTGAGE30US ~ observation_date, data = zins, FUN = mean)
angebot <- read.csv("daten_roh/ACTLISCOUUS.csv")

daten <- merge(daten, zins, by = "observation_date")
daten <- merge(daten, angebot, by = "observation_date", all.x = TRUE)

vorjahr <- c(rep(NA, 12), 1:(nrow(daten) - 12))
daten$d_preis   <- (daten$real / daten$real[vorjahr] - 1) * 100
daten$d_angebot <- (daten$ACTLISCOUUS / daten$ACTLISCOUUS[vorjahr] - 1) * 100
daten$d_zins    <- daten$MORTGAGE30US - daten$MORTGAGE30US[vorjahr]

ggplot(daten, aes(x = d_angebot, y = d_preis)) +
  geom_point() +
  labs(x = "Angebot, Änderung zum Vorjahr (%)",
       y = "Realer Preis, Änderung zum Vorjahr (%)")

cor(daten$d_preis, daten$d_angebot, use = "complete.obs")
cor(daten$d_preis, daten$d_zins, use = "complete.obs")
daten$aktuell <- daten$datum >= as.Date("2025-01-01")

ggplot(daten, aes(x = d_angebot, y = d_preis, colour = aktuell)) +
  geom_point() +
  geom_hline(yintercept = 0) +
  geom_vline(xintercept = 0) +
  geom_text(data = subset(daten, aktuell), aes(label = format(datum, "%m/%y")),
            vjust = -1, size = 3, show.legend = FALSE) +
  labs(x = "Angebot, Änderung zum Vorjahr (%)",
       y = "Realer Preis, Änderung zum Vorjahr (%)", colour = "ab 2025")
