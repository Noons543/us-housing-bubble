gross <- merge(neubau, billig, by = "GEOID")
names(gross)[names(gross) == "VALUE1"] <- "altkredite"

anstieg <- wert("UR", 2026) - wert("UR", 2023)
gross$arbeitslos <- anstieg[gross$GEOID]

summary(lm(preis ~ arbeitslos + bau + altkredite + zuzug, data = gross))
bau_alt   <- sapply(state.abb, mittel, art = "BPPRIV", von = 1999, bis = 2003) * 12 /
  wert("POP", 2003)
preis_alt <- (wert("STHPI", 2010) / wert("STHPI", 2007) - 1) * 100

cor(bau_alt, preis_alt)
summary(lm(preis_alt ~ bau_alt))
