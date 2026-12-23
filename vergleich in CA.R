library(ggplot2)
x <- read.csv("daten_roh/staaten/CASTHPI.csv")
preis <- tapply(x[, 2], substr(x$observation_date, 1, 4), mean, na.rm = TRUE)

verlauf <- function(start) {
  werte <- preis[as.character(start:(start + 6))]
  data.frame(krise = as.character(start), jahre = 0:6,
             preis = as.numeric(werte / werte[1] * 100))
}
ca <- rbind(verlauf(1990), verlauf(2006), verlauf(2019))

ggplot(ca, aes(x = jahre, y = preis, colour = krise)) +
  geom_line() +
  geom_hline(yintercept = 100, linetype = "dashed") +
  labs(title = "Kalifornien: Hauspreis nach Beginn der Krise",
       x = "Jahre nach dem Start", y = "Start = 100", colour = "Start")

subset(ca, jahre == 5)
