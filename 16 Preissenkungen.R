library(ggplot2)
fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
download.file(paste0(fred, "PRIREDCOUUS"),    "daten_roh/PRIREDCOUUS.csv")
download.file(paste0(fred, "MEDDAYONMARUS"),  "daten_roh/MEDDAYONMARUS.csv")

gesenkt <- read.csv("daten_roh/PRIREDCOUUS.csv")
aktiv   <- read.csv("daten_roh/ACTLISCOUUS.csv")

h7 <- merge(gesenkt, aktiv, by = "observation_date")
h7$anteil <- h7$PRIREDCOUUS / h7$ACTLISCOUUS * 100
h7$jahr   <- substr(h7$observation_date, 1, 4)
h7 <- subset(h7, substr(observation_date, 6, 7) == "09")

ggplot(h7, aes(x = jahr, y = anteil)) +
  geom_col() +
  geom_text(aes(label = round(anteil, 1)), vjust = -0.5) +
  labs(title = "Inserate mit Preissenkung (jeweils September)",
       x = NULL, y = "Anteil (%)")
