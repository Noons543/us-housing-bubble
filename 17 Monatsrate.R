library(ggplot2)
download.file("https://fred.stlouisfed.org/graph/fredgraph.csv?id=LES1252881600Q",
              "daten_roh/LES1252881600Q.csv")

jahr_mittel <- function(datei) {
  x <- read.csv(paste0("daten_roh/", datei, ".csv"))
  jahr <- substr(x$observation_date, 1, 4)
  tapply(x[, 2], jahr, mean, na.rm = TRUE)[as.character(2005:2026)]
}

preis <- jahr_mittel("CSUSHPISA") / jahr_mittel("CPIAUCSL")
lohn  <- jahr_mittel("LES1252881600Q")
zins  <- jahr_mittel("MORTGAGE30US") / 100 / 12
rate  <- preis * zins / (1 - (1 + zins)^-360)

last <- rate / lohn
kaufkraft <- data.frame(jahr = 2005:2026, last = as.numeric(last / last["2007"] * 100))

ggplot(kaufkraft, aes(x = jahr, y = last)) +
  geom_line() +
  geom_hline(yintercept = 100, linetype = "dashed") +
  labs(title = "Monatsrate im Verhältnis zum Lohn",
       x = "Jahr", y = "2007 = 100 (höher = schwerer leistbar)")

round(kaufkraft$last[kaufkraft$jahr %in% c(2012, 2021, 2024, 2026)], 1)
