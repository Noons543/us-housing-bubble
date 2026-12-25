library(ggplot2)

jahresschnitt <- function(datei) {
  x <- read.csv(paste0("daten_roh/", datei, ".csv"))
  tapply(x[, 2], substr(x$observation_date, 1, 4), mean, na.rm = TRUE)
}
inflation <- jahresschnitt("CPIAUCSL")

jobkrisen <- NULL
for (s in state.abb) {
  quote <- jahresschnitt(paste0("staaten/", s, "UR"))
  haus  <- jahresschnitt(paste0("staaten/", s, "STHPI"))
  haus  <- haus / inflation[names(haus)]

  jahr <- 1980
  while (jahr <= 2023) {
    q <- quote[as.character(jahr:(jahr + 2))]
    if (q[3] - q[1] >= 2 & q[2] > q[1]) {
      start  <- haus[as.character(jahr)]
      vorher <- haus[as.character(jahr - 5)]
      danach <- haus[as.character(jahr:min(jahr + 5, 2026))]
      jobkrisen <- rbind(jobkrisen, data.frame(
        staat = s, jahr = jahr,
        boom  = (start / vorher - 1) * 100,
        fall  = (min(danach) / start - 1) * 100))
      jahr <- jahr + 5
    } else {
      jahr <- jahr + 1
    }
  }
}

jobkrisen$krise <- cut(jobkrisen$jahr, breaks = c(1979, 1985, 1995, 2005, 2012, 2023),
                       labels = c("um 1980", "um 1990", "um 2000", "um 2007", "Corona"))

ggplot(jobkrisen, aes(x = boom, y = fall)) +
  geom_hline(yintercept = -10, linetype = "dashed") +
  geom_vline(xintercept = 25, linetype = "dashed") +
  geom_text(aes(label = staat), size = 3) +
  facet_wrap(~ krise) +
  labs(title = "Jobkrise: Fallen die Preise tiefer, wenn vorher ein Boom war?",
       x = "Anstieg der Hauspreise in den 5 Jahren davor (%, nach Inflation)",
       y = "Rückgang in den 5 Jahren danach (%)")

jobkrisen$grosser_boom <- jobkrisen$boom >= 25
jobkrisen$crash        <- jobkrisen$fall <= -10
aggregate(cbind(crash, faelle = 1) ~ grosser_boom + krise, data = jobkrisen, FUN = sum)

# Und heute? Wie viele Staaten hatten bis 2022 einen grossen Boom,
# und wie stark stieg die Arbeitslosigkeit in den letzten zwei Jahren?
boom_heute <- sapply(state.abb, function(s) {
  haus <- jahresschnitt(paste0("staaten/", s, "STHPI"))
  haus <- haus / inflation[names(haus)]
  (haus["2022"] / haus["2017"] - 1) * 100
})
job_heute <- sapply(state.abb, function(s) {
  quote <- jahresschnitt(paste0("staaten/", s, "UR"))
  quote["2026"] - quote["2024"]
})
sum(boom_heute >= 25)
round(max(job_heute), 1)
