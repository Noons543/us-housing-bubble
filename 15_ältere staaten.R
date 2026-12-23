alt <- read.csv("daten_roh/B25007_2019_staaten.csv")
alt$anteil65 <- alt$ab65 / alt$eigentuemer * 100

h1 <- merge(alt, neubau, by = "GEOID")
h1 <- merge(h1, staaten[, c("GEOID", "inserate")], by = "GEOID")

ggplot(h1, aes(x = anteil65, y = preis)) +
  geom_text(aes(label = GEOID)) +
  geom_smooth(method = "lm", se = FALSE) +
  labs(x = "Eigentümer ab 65 (%)", y = "Hauspreise 2023 bis 2026 (%)")

cor(h1$anteil65, h1$inserate)
cor(h1$anteil65, h1$preis)
summary(lm(preis ~ anteil65 + bau + zuzug, data = h1))
