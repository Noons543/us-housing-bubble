download.file("https://www.census.gov/housing/hvs/data/histtab19.xlsx",
              "daten_roh/eigentum_nach_alter.xlsx", mode = "wb")

download.file(paste0("https://www2.census.gov/programs-surveys/demo/tables/",
                     "geographic-mobility/time-series/historic/hst_mig_a_4.xlsx"),
              "daten_roh/umzuege_nach_besitz.xlsx", mode = "wb")
library(ggplot2)
einzug <- read.csv("daten_roh/B25128_eigentuemer_einzug.csv")

gesamt <- aggregate(haushalte ~ jahr + alter, data = einzug, FUN = sum)
frisch <- subset(einzug, eingezogen %in% c("2017 oder spaeter", "2023 oder spaeter"))

tab <- merge(frisch, gesamt, by = c("jahr", "alter"))
tab$anteil <- tab$haushalte.x / tab$haushalte.y * 100

ggplot(tab, aes(x = alter, y = anteil, fill = factor(jahr))) +
  geom_col(position = "dodge") +
  labs(title = "Frisch eingezogene Eigentümer", x = "Alter",
       y = "Anteil (%)", fill = "Jahr")
