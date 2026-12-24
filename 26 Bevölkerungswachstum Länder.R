library(ggplot2)

codes <- c(US = "US", Canada = "CA", Australia = "AU", Germany = "DE", Sweden = "SE",
           Denmark = "DK", Netherlands = "NL", Luxembourg = "LU", Ireland = "IE",
           Portugal = "PT", Slovenia = "SI", "New Zealand" = "NZ")

leute <- NULL
for (land in names(codes)) {
  reihe <- paste0("POPTOT", codes[land], "A647NWDB")
  datei <- paste0("daten_roh/", reihe, ".csv")
  download.file(paste0("https://fred.stlouisfed.org/graph/fredgraph.csv?id=", reihe), datei)
  x     <- read.csv(datei)
  jahr  <- substr(x$observation_date, 1, 4)
  leute <- rbind(leute, data.frame(
    land = land,
    neue = (x[jahr == "2021", 2] - x[jahr == "2011", 2]) / x[jahr == "2021", 2] * 1000))
}

test6 <- merge(test4, leute, by = "land")
test6$ueberschuss <- test6$gebaut - test6$neue / 2.5

ggplot(test6, aes(x = ueberschuss, y = fall)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8) +
  labs(title = "Fallen die Preise stärker, wo mehr als nötig gebaut wurde?",
       x = "Neue Wohnungen minus Bedarf (pro 1.000 Einwohner)",
       y = "Größter Rückgang der Hauspreise (%)", colour = NULL)

cor(test6$ueberschuss, test6$fall)
cor(test6$gebaut, test6$neue)
