library(ggplot2)

h7 <- data.frame(jahr   = c("2019", "2022", "2025", "2026"),
                 anteil = c(17.4, 20.2, 19.9, 20.8))

ggplot(h7, aes(x = jahr, y = anteil)) +
  geom_col() +
  geom_text(aes(label = anteil), vjust = -0.5) +
  labs(title = "Inserate mit Preissenkung (jeweils September)",
       x = NULL, y = "Anteil (%)")
