codes <- c(US = "US", Canada = "CA", Australia = "AU", Germany = "DE", Sweden = "SE",
           Denmark = "DK", Netherlands = "NL", Luxembourg = "LU", Ireland = "IE",
           Portugal = "PT", Israel = "IL", Slovenia = "SI", "New Zealand" = "NZ")

jobs <- NULL
for (land in names(codes)) {
  reihe <- paste0("LRHUTTTT", codes[land], "Q156S")
  datei <- paste0("daten_roh/", reihe, ".csv")
  download.file(paste0("https://fred.stlouisfed.org/graph/fredgraph.csv?id=", reihe), datei)
  x     <- read.csv(datei)
  jahr  <- substr(x$observation_date, 1, 4)
  jobs  <- rbind(jobs, data.frame(
    land    = land,
    anstieg = mean(x[jahr == "2024", 2]) - mean(x[jahr == "2022", 2])))
}

test2 <- merge(gruppe, jobs, by = "land")

ggplot(test2, aes(x = anstieg, y = fall)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8) +
  labs(title = "Fallen die Preise stärker, wo mehr Jobs verloren gingen?",
       x = "Anstieg der Arbeitslosenquote 2022 bis 2024 (Prozentpunkte)",
       y = "Größter Rückgang der Hauspreise (%)", colour = NULL)

cor(test2$anstieg, test2$fall)
