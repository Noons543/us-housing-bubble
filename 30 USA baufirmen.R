library(ggplot2)

for (reihe in c("NHFSEPCS", "MSPNHSUS")) {
  download.file(paste0("https://fred.stlouisfed.org/graph/fredgraph.csv?id=", reihe),
                paste0("daten_roh/", reihe, ".csv"))
}

fertig <- read.csv("daten_roh/NHFSEPCS.csv")
names(fertig) <- c("datum", "haeuser")
fertig$datum  <- as.Date(fertig$datum)

ggplot(fertig, aes(x = datum, y = haeuser)) +
  geom_line(linewidth = 1) +
  labs(title = "USA: fertige Neubauten, die keiner gekauft hat",
       x = NULL, y = "Häuser (in Tausend)")

preis <- read.csv("daten_roh/MSPNHSUS.csv")
names(preis) <- c("datum", "preis")
preis$jahr <- substr(preis$datum, 1, 4)
preis <- aggregate(preis ~ jahr, data = preis, FUN = mean)

tail(fertig, 1)
tail(preis, 5)
round((preis$preis[preis$jahr == "2026"] / preis$preis[preis$jahr == "2022"] - 1) * 100)
