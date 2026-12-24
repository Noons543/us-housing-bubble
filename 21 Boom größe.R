gruppe <- subset(booms, ende >= 2021)

gruppe$boom <- NA
for (i in 1:nrow(gruppe)) {
  preis    <- laender[[gruppe$land[i]]]
  zeilen   <- which(zeit >= gruppe$start[i] & zeit <= gruppe$ende[i])
  anstieg  <- preis[zeilen] / preis[zeilen - 20] - 1
  gruppe$boom[i] <- max(anstieg) * 100
}

ggplot(gruppe, aes(x = boom, y = fall)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8) +
  labs(title = "Fallen größere Booms tiefer?",
       x = "Stärkster Anstieg in fünf Jahren (%)",
       y = "Größter Rückgang danach (%)", colour = NULL)

cor(gruppe$boom, gruppe$fall)
