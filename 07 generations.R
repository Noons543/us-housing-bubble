library(ggplot2)
alter <- read.csv("daten_roh/dfa/dfa-age-shares.csv")
jahr  <- substr(alter$Date, 1, 4)
monat <- as.numeric(substr(alter$Date, 7, 7)) * 3 - 2
alter$datum <- as.Date(paste(jahr, monat, "01", sep = "-"))
alter <- subset(alter, datum >= "2007-01-01")
alter$Alter <- factor(alter$Category,
                      levels = c("ageunder40", "age40to54", "age55to69", "age70plus"),
                      labels = c("unter 40", "40 bis 54", "55 bis 69", "ab 70"))

enden <- subset(alter, datum == min(datum) | datum == max(datum))

ggplot(alter, aes(x = datum, y = Real.estate, colour = Alter)) +
  geom_line(linewidth = 1) +
  geom_point(data = enden, size = 2) +
  geom_text(data = enden, aes(label = paste0(Real.estate, " %")),
            vjust = -1, show.legend = FALSE) +
  scale_y_continuous(limits = c(0, 40)) +
  labs(title = "Wem gehört das Immobilienvermögen?",
       x = NULL, y = "Anteil (%)", colour = "Alter")
