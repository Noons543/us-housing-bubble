library(ggplot2)

haushalte <- data.frame(
  zeitraum = rep(c("2010 bis 2019", "2019 bis 2025"), each = 2),
  gruppe   = rep(c("Eigentümer", "Mieter"), times = 2),
  zuwachs  = c(78724862 - 74873372, 44077990 - 39694047,
               87511734 - 78724862, 46551688 - 44077990) / 1e6)

ggplot(haushalte, aes(x = zeitraum, y = zuwachs, fill = gruppe)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = round(zuwachs, 1)), vjust = -0.5,
            position = position_dodge(width = 0.9)) +
  labs(title = "Zuwachs an Haushalten", x = NULL, y = "Millionen", fill = NULL)

# Wächst die Zahl der Mieter schneller als die der Eigentümer? (Census HVS über FRED, in Tausend)
fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
jahr_schnitt <- function(id) {
  datei <- paste0("daten_roh/", id, ".csv")
  if (!file.exists(datei)) download.file(paste0(fred, id), datei)
  x <- read.csv(datei)
  tapply(x[, 2], substr(x$observation_date, 1, 4), mean)
}
jahre      <- c("2007", "2016", "2019", "2025")
eigentum   <- jahr_schnitt("EOWNOCCUSQ176N")[jahre] / 1000
miete      <- jahr_schnitt("ERNTOCCUSQ176N")[jahre] / 1000

round(miete / (eigentum + miete) * 100, 1)                    # Anteil der Mieter in %
round(rbind(eigentum = diff(eigentum), miete = diff(miete)), 1)   # Zuwachs in Millionen
round(rbind(eigentum = diff(eigentum) / head(eigentum, -1),
            miete    = diff(miete) / head(miete, -1)) * 100)      # Zuwachs in %
