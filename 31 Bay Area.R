library(ggplot2)

download.file("https://fred.stlouisfed.org/graph/fredgraph.csv?id=SFXRSA", "daten_roh/SFXRSA.csv")

bucht     <- read.csv("daten_roh/SFXRSA.csv")
inflation <- read.csv("daten_roh/CPIAUCSL.csv")
bucht     <- merge(bucht, inflation, by = "observation_date")
names(bucht) <- c("datum", "preis", "inflation")
bucht <- subset(bucht, datum >= "2022-05-01" & !is.na(inflation))

verlauf <- rbind(
  data.frame(datum = bucht$datum, art = "Preisschild",
             wert = bucht$preis / bucht$preis[1] * 100),
  data.frame(datum = bucht$datum, art = "Nach Inflation",
             wert = (bucht$preis / bucht$inflation) /
               (bucht$preis[1] / bucht$inflation[1]) * 100))
verlauf$datum <- as.Date(verlauf$datum)

ggplot(verlauf, aes(x = datum, y = wert, colour = art)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 90, linetype = "dashed") +
  labs(title = "Bay Area: Hauspreise seit dem Hochpunkt im Mai 2022",
       x = NULL, y = "Mai 2022 = 100", colour = NULL)

tail(verlauf[verlauf$art == "Preisschild", ], 1)
tail(verlauf[verlauf$art == "Nach Inflation", ], 1)
