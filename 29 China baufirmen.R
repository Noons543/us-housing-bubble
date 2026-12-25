library(ggplot2)

# Quelle: National Bureau of Statistics of China, Jahresberichte 2020 bis 2025
# Einheit: 100 Millionen Yuan
baufirmen <- data.frame(
  jahr      = 2020:2025,
  gesamt    = c(193115, 201132, 148979, 127459, 107661, 93117),
  bank      = c( 26676,  23296,  17388,  15595,  15217, 14094),
  eigen     = c( 63377,  65428,  52940,  41989,  37746, 33149),
  anzahlung = c( 66547,  73946,  49289,  43202,  33571, 28089),
  hypothek  = c( 29976,  32388,  23815,  21489,  15661, 12852))

baufirmen$kaeufer <- baufirmen$anzahlung + baufirmen$hypothek

geld <- rbind(
  data.frame(jahr = baufirmen$jahr, quelle = "Käufer",       yuan = baufirmen$kaeufer),
  data.frame(jahr = baufirmen$jahr, quelle = "Eigenes Geld", yuan = baufirmen$eigen),
  data.frame(jahr = baufirmen$jahr, quelle = "Bankkredite",  yuan = baufirmen$bank))

ggplot(geld, aes(x = factor(jahr), y = yuan / 10000, fill = quelle)) +
  geom_col(position = "dodge") +
  labs(title = "Woher kam das Geld der Baufirmen in China?",
       x = NULL, y = "Billionen Yuan", fill = NULL)

round(baufirmen$kaeufer / baufirmen$gesamt * 100)
round(baufirmen$bank / baufirmen$gesamt * 100)
round((baufirmen$kaeufer[6] / baufirmen$kaeufer[2] - 1) * 100)
