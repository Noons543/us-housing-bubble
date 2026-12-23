download.file(paste0("https://www.fhfa.gov/document/d/nmdb/",
                     "nmdb-outstanding-mortgage-statistics-states-quarterly.zip"),
              "daten_roh/nmdb_staaten.zip", mode = "wb")
unzip("daten_roh/nmdb_staaten.zip", exdir = "daten_roh/nmdb")

dir.create("daten_roh/staaten")
fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="

for (s in state.abb) {
  name <- paste0("NEWLISCOU", s)
  download.file(paste0(fred, name),
                paste0("daten_roh/staaten/", name, ".csv"), quiet = TRUE)
  Sys.sleep(0.5)
}

length(list.files("daten_roh/staaten"))
library(ggplot2)

nm <- read.csv("daten_roh/nmdb/nmdb-outstanding-mortgage-statistics-states-quarterly.csv")
billig <- subset(nm, MARKET == "All Mortgages" & PERIOD == "2021Q4" &
                   SERIESID %in% c("PCT_INTRATE_LT_3", "PCT_INTRATE_3_4"))
billig <- aggregate(VALUE1 ~ GEOID, data = billig, FUN = sum)

rueckgang <- function(s) {
  name <- paste0("NEWLISCOU", s)
  x <- read.csv(paste0("daten_roh/staaten/", name, ".csv"))
  jahr <- substr(x$observation_date, 1, 4)
  (sum(x[jahr == "2023", name]) / sum(x[jahr == "2019", name]) - 1) * 100
}

staaten <- data.frame(GEOID = state.abb, inserate = sapply(state.abb, rueckgang))
staaten <- merge(staaten, billig, by = "GEOID")

ggplot(staaten, aes(x = VALUE1, y = inserate)) +
  geom_text(aes(label = GEOID)) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(x = "Kredite unter 4 %, Ende 2021 (%)",
       y = "Neue Inserate 2023 gegenüber 2019 (%)")

summary(lm(inserate ~ VALUE1, data = staaten))
