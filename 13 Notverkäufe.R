fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="

for (s in state.abb) {
  name <- paste0(s, "UR")
  download.file(paste0(fred, name),
                paste0("daten_roh/staaten/", name, ".csv"), quiet = TRUE)
  Sys.sleep(0.5)
}

download.file(paste0("https://www.fhfa.gov/document/d/nmdb/",
                     "nmdb-mortgage-performance-statistics-states-quarterly.zip"),
              "daten_roh/nmdb_verzug.zip", mode = "wb")
unzip("daten_roh/nmdb_verzug.zip", exdir = "daten_roh/nmdb")

length(list.files("daten_roh/staaten"))
library(ggplot2)

mittel <- function(s, art, von, bis) {
  x <- read.csv(paste0("daten_roh/staaten/", s, art, ".csv"))
  jahr <- as.numeric(substr(x$observation_date, 1, 4))
  mean(x[jahr >= von & jahr <= bis, 2])
}
wert <- function(art, jahr) sapply(state.abb, mittel, art = art, von = jahr, bis = jahr)

krise <- data.frame(GEOID = state.abb, zeit = "Finanzkrise",
                    arbeitslos = wert("UR", 2010) - wert("UR", 2007),
                    preis = (wert("STHPI", 2012) / wert("STHPI", 2007) - 1) * 100)

heute <- data.frame(GEOID = state.abb, zeit = "Heute",
                    arbeitslos = wert("UR", 2026) - wert("UR", 2022),
                    preis = (wert("STHPI", 2026) / wert("STHPI", 2022) - 1) * 100)

ggplot(rbind(krise, heute), aes(x = arbeitslos, y = preis, colour = zeit)) +
  geom_point() +
  geom_smooth(data = krise, method = "lm", se = FALSE) +
  labs(x = "Anstieg der Arbeitslosenquote (Prozentpunkte)",
       y = "Hauspreise (%)", colour = NULL)

summary(lm(preis ~ arbeitslos, data = krise))
