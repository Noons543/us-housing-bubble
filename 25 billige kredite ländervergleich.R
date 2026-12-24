library(ggplot2)

nm <- read.csv("daten_roh/nmdb/nmdb-outstanding-mortgage-statistics-states-quarterly.csv")
billig <- subset(nm, MARKET == "All Mortgages" & PERIOD == "2021Q4" &
                   SERIESID %in% c("PCT_INTRATE_LT_3", "PCT_INTRATE_3_4"))
billig <- aggregate(VALUE1 ~ GEOID, data = billig, FUN = sum)

preis_plus <- function(s) {
  x    <- read.csv(paste0("daten_roh/staaten/", s, "STHPI.csv"))
  jahr <- substr(x$observation_date, 1, 4)
  (mean(x[jahr == "2026", 2]) / mean(x[jahr == "2022", 2]) - 1) * 100
}

preise <- data.frame(GEOID = state.abb, preis = sapply(state.abb, preis_plus))
test5  <- merge(preise, billig, by = "GEOID")

ggplot(test5, aes(x = VALUE1, y = preis)) +
  geom_text(aes(label = GEOID), size = 3) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  labs(title = "Halten billige Kredite die Preise oben?",
       x = "Kredite unter 4 % Ende 2021 (% aller Kredite)",
       y = "Hauspreise 2022 bis 2026 (%)")

cor(test5$VALUE1, test5$preis)
