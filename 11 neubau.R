fred  <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
arten <- c("BPPRIV", "STHPI", "POP")

for (art in arten) {
  for (s in state.abb) {
    name <- paste0(s, art)
    download.file(paste0(fred, name),
                  paste0("daten_roh/staaten/", name, ".csv"), quiet = TRUE)
    Sys.sleep(0.5)
  }
  print(art)
}

length(list.files("daten_roh/staaten"))
library(ggplot2)

mittel <- function(s, art, von, bis) {
  x <- read.csv(paste0("daten_roh/staaten/", s, art, ".csv"))
  jahr <- as.numeric(substr(x$observation_date, 1, 4))
  mean(x[jahr >= von & jahr <= bis, 2])
}

pop19 <- sapply(state.abb, mittel, art = "POP", von = 2019, bis = 2019)
pop23 <- sapply(state.abb, mittel, art = "POP", von = 2023, bis = 2023)
hpi23 <- sapply(state.abb, mittel, art = "STHPI", von = 2023, bis = 2023)
hpi26 <- sapply(state.abb, mittel, art = "STHPI", von = 2026, bis = 2026)
bau   <- sapply(state.abb, mittel, art = "BPPRIV", von = 2015, bis = 2019)

neubau <- data.frame(GEOID  = state.abb,
                     bau    = bau * 12 / pop19,
                     zuzug  = (pop23 / pop19 - 1) * 100,
                     preis  = (hpi26 / hpi23 - 1) * 100)

ggplot(neubau, aes(x = bau, y = preis)) +
  geom_text(aes(label = GEOID)) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(x = "Baugenehmigungen pro 1.000 Einwohner (2015-2019)",
       y = "Hauspreise 2023 bis 2026 (%)")

summary(lm(preis ~ bau, data = neubau))
summary(lm(preis ~ bau + zuzug, data = neubau))
