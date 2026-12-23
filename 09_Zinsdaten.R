adresse <- paste0("https://www.fhfa.gov/document/d/nmdb/",
                  "nmdb-outstanding-mortgage-statistics-national-census-areas-quarterly.zip")

download.file(adresse, "daten_roh/nmdb.zip", mode = "wb")
unzip("daten_roh/nmdb.zip", exdir = "daten_roh/nmdb")
list.files("daten_roh/nmdb")
library(ggplot2)

nmdb <- read.csv(paste0("daten_roh/nmdb/",
                        "nmdb-outstanding-mortgage-statistics-national-census-areas-quarterly.csv"))
alt <- subset(nmdb, GEOID == "USA" & MARKET == "All Mortgages" &
                SERIESID == "AVE_INTRATE", select = c(PERIOD, VALUE1))

neu <- read.csv("daten_roh/MORTGAGE30US.csv")
tag <- as.Date(neu$observation_date)
neu$PERIOD <- paste0(format(tag, "%Y"), quarters(tag))
neu <- aggregate(MORTGAGE30US ~ PERIOD, data = neu, FUN = mean)

zins <- merge(alt, neu, by = "PERIOD")
zins$luecke <- zins$MORTGAGE30US - zins$VALUE1

ggplot(zins, aes(x = PERIOD, y = luecke, fill = luecke > 0)) +
  geom_col(show.legend = FALSE) +
  scale_x_discrete(breaks = paste0(2013:2026, "Q1")) +
  labs(title = "Zinslücke: neuer minus alter Zins",
       x = NULL, y = "Prozentpunkte")
