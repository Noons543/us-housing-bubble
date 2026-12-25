library(ggplot2)

codes <- c(Australia = "AU", Belgium = "BE", Canada = "CA", Switzerland = "CH",
           Germany = "DE", Denmark = "DK", Spain = "ES", Finland = "FI",
           France = "FR", UK = "GB", Ireland = "IE", Italy = "IT",
           Japan = "JP", "S. Korea" = "KR", Luxembourg = "LU", Netherlands = "NL",
           Norway = "NO", "New Zealand" = "NZ", Sweden = "SE", US = "US",
           Israel = "IL", Colombia = "CO")

for (code in codes) {
  reihe <- paste0("Q", code, "HAM770A")
  download.file(paste0("https://fred.stlouisfed.org/graph/fredgraph.csv?id=", reihe),
                paste0("daten_roh/", reihe, ".csv"))
}

test7 <- NULL
for (i in which(booms$land %in% names(codes) & booms$ausgang != "noch offen")) {
  land  <- booms$land[i]
  phase <- zeit >= booms$start[i] & zeit <= booms$ende[i]
  hoch  <- zeit[phase][which.max(laender[[land]][phase])]
  
  x      <- read.csv(paste0("daten_roh/Q", codes[land], "HAM770A.csv"))
  x$zeit <- as.numeric(substr(x$observation_date, 1, 4)) +
    (as.numeric(substr(x$observation_date, 6, 7)) - 1) / 12
  if (!(hoch - 5) %in% x$zeit) next
  
  test7 <- rbind(test7, data.frame(
    land = land, hoch = hoch, fall = booms$fall[i], ausgang = booms$ausgang[i],
    plus = x[x$zeit == hoch, 2] - x[x$zeit == hoch - 5, 2]))
}

ggplot(test7, aes(x = plus, y = fall)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  geom_vline(xintercept = 0, linetype = "dashed") +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = paste(land, floor(hoch))), size = 3, vjust = -0.8) +
  labs(title = "Fallen die Preise tiefer, wenn vorher mehr Schulden entstanden?",
       x = "Neue Haushaltsschulden in 5 Jahren (Prozentpunkte des BIP)",
       y = "Größter Rückgang der Hauspreise (%)", colour = NULL)

table(test7$ausgang, test7$plus > 0)
aggregate(plus ~ ausgang, data = test7, FUN = mean)
cor(test7$plus, test7$fall)
