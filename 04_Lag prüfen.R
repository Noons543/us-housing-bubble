vor6  <- c(rep(NA, 6),  1:(nrow(daten) - 6))
vor12 <- c(rep(NA, 12), 1:(nrow(daten) - 12))

daten$d_angebot6 <- daten$d_angebot[vor6]
daten$d_zins12   <- daten$d_zins[vor12]

daten$phase <- cut(daten$datum,
                   breaks = as.Date(c("2007-01-01", "2013-01-01", "2020-01-01", "2027-01-01")),
                   labels = c("2007-2012", "2013-2019", "2020-2026"))

ggplot(daten, aes(x = d_zins12, y = d_preis, colour = phase)) +
  geom_point() +
  labs(x = "Zinsänderung 12 Monate früher (Prozentpunkte)",
       y = "Realer Preis, Änderung zum Vorjahr (%)", colour = NULL)

cor(daten$d_preis, daten$d_angebot6, use = "complete.obs")

p2 <- subset(daten, phase == "2013-2019")
p3 <- subset(daten, phase == "2020-2026")
cor(p2$d_preis, p2$d_zins12, use = "complete.obs")
cor(p3$d_preis, p3$d_zins12, use = "complete.obs")
