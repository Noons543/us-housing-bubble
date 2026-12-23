library(ggplot2)

preise <- read.csv("daten_roh/CSUSHPISA.csv")
cpi    <- read.csv("daten_roh/CPIAUCSL.csv")

daten <- merge(preise, cpi, by = "observation_date")
daten$datum <- as.Date(daten$observation_date)
daten <- subset(daten, datum >= "2007-01-01")

daten$real <- daten$CSUSHPISA / daten$CPIAUCSL

daten$nominal_index <- daten$CSUSHPISA / daten$CSUSHPISA[1] * 100
daten$real_index    <- daten$real / daten$real[1] * 100

ggplot(daten, aes(x = datum)) +
  geom_line(aes(y = nominal_index, colour = "nominal")) +
  geom_line(aes(y = real_index, colour = "real")) +
  labs(title = "US-Hauspreise seit 2007", x = NULL,
       y = "Index (Januar 2007 = 100)", colour = NULL)

tail(daten[, c("datum", "nominal_index", "real_index")])
