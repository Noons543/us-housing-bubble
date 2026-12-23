library(ggplot2)

neu <- read.csv("daten_roh/NEWLISCOUUS.csv")
neu$datum <- as.Date(neu$observation_date)
neu$monat <- format(neu$datum, "%m")

basis <- subset(neu, format(datum, "%Y") == "2019")
neu$basis2019 <- basis$NEWLISCOUUS[match(neu$monat, basis$monat)]
neu$abweichung <- (neu$NEWLISCOUUS / neu$basis2019 - 1) * 100

ggplot(neu, aes(x = datum, y = abweichung)) +
  geom_line() +
  geom_hline(yintercept = 0) +
  geom_vline(xintercept = as.Date("2022-03-01"), linetype = "dashed") +
  labs(title = "Neue Inserate gegenüber 2019", x = NULL, y = "Abweichung (%)")
