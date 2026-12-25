# Erzeugt die sieben Bilder fuer die README (englische Beschriftung).
# Rechnet genauso wie die Skripte 02, 13, 17, 29, 31 und "vergleich in CA".
library(ggplot2)
dir.create("bilder", showWarnings = FALSE)

speichern <- function(name) {
  ggsave(paste0("bilder/", name, ".png"), width = 8, height = 4.5, dpi = 150, bg = "white")
}
jahr_mittel <- function(datei) {
  x <- read.csv(paste0("daten_roh/", datei, ".csv"))
  tapply(x[, 2], substr(x$observation_date, 1, 4), mean, na.rm = TRUE)
}
theme_set(theme_minimal(base_size = 13) + theme(legend.position = "top"))

# Bild 1: Hauspreise seit 2007
preise <- merge(read.csv("daten_roh/CSUSHPISA.csv"), read.csv("daten_roh/CPIAUCSL.csv"),
                by = "observation_date")
preise$datum <- as.Date(preise$observation_date)
preise <- subset(preise, datum >= "2007-01-01")
real <- preise$CSUSHPISA / preise$CPIAUCSL
bild1 <- rbind(
  data.frame(datum = preise$datum, wert = (preise$CSUSHPISA / preise$CSUSHPISA[1] - 1) * 100,
             art = "nominal"),
  data.frame(datum = preise$datum, wert = (real / real[1] - 1) * 100,
             art = "adjusted for inflation"))

ggplot(bild1, aes(x = datum, y = wert, colour = art)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(title = "US house prices since 2007", x = "Year",
       y = "Change since January 2007 (%)", colour = NULL)
speichern("1_house_prices")

# Bild 2: Monatsrate im Verhaeltnis zum Lohn
jahre <- as.character(2005:2026)
preis <- jahr_mittel("CSUSHPISA")[jahre] / jahr_mittel("CPIAUCSL")[jahre]
zins  <- jahr_mittel("MORTGAGE30US")[jahre] / 100 / 12
last  <- preis * zins / (1 - (1 + zins)^-360) / jahr_mittel("LES1252881600Q")[jahre]
bild2 <- data.frame(jahr = 2005:2026, last = as.numeric((last / last["2007"] - 1) * 100))

ggplot(bild2, aes(x = jahr, y = last)) +
  geom_line(linewidth = 1, colour = "steelblue") +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(title = "Mortgage payment on a new purchase, relative to wages", x = "Year",
       y = "Change since 2007 (%)")
speichern("2_affordability")

# Bild 3: Arbeitslosigkeit und Preise in den Staaten, 2007 bis 2012
staat <- function(art, jahr) {
  sapply(state.abb, function(s) {
    unname(jahr_mittel(paste0("staaten/", s, art))[as.character(jahr)])
  })
}
bild3 <- data.frame(staat = state.abb,
                    arbeitslos = staat("UR", 2010) - staat("UR", 2007),
                    preis = (staat("STHPI", 2012) / staat("STHPI", 2007) - 1) * 100)

ggplot(bild3, aes(x = arbeitslos, y = preis)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, colour = "steelblue") +
  geom_text(aes(label = staat), size = 3) +
  labs(title = "Financial crisis: more job losses, larger price declines",
       x = "Rise in unemployment rate, 2007 to 2010 (percentage points)",
       y = "Change in house prices, 2007 to 2012 (%)")
speichern("3_unemployment_states")

# Bild 4: Kalifornien in drei Krisen
ca <- jahr_mittel("staaten/CASTHPI")
verlauf <- function(start, name) {
  werte <- ca[as.character(start:(start + 6))]
  data.frame(krise = name, jahre = 0:6, preis = as.numeric((werte / werte[1] - 1) * 100))
}
bild4 <- rbind(verlauf(1990, "from 1990"), verlauf(2006, "from 2006"),
               verlauf(2019, "from 2019 (Covid)"))

# Darunter: die Arbeitslosenquote in denselben Jahren
quote <- jahr_mittel("staaten/CAUR")
quote_verlauf <- function(start, name) {
  data.frame(krise = name, jahre = 0:6,
             preis = as.numeric(quote[as.character(start:(start + 6))]))
}
oben  <- "Change in house prices\nsince the start year (%)"
unten <- "Unemployment rate (%)"
beide <- rbind(
  cbind(bild4, feld = oben),
  cbind(rbind(quote_verlauf(1990, "from 1990"), quote_verlauf(2006, "from 2006"),
              quote_verlauf(2019, "from 2019 (Covid)")), feld = unten))
beide$feld <- factor(beide$feld, levels = c(oben, unten))

ggplot(beide, aes(x = jahre, y = preis, colour = krise)) +
  geom_line(linewidth = 1) +
  geom_hline(data = data.frame(feld = factor(oben, levels = c(oben, unten))),
             aes(yintercept = 0), linetype = "dashed") +
  facet_wrap(~ feld, ncol = 1, scales = "free_y", strip.position = "left") +
  scale_x_continuous(breaks = 0:6) +
  labs(title = "California: house prices and unemployment in three downturns",
       x = "Years after the start year (1990, 2006 or 2019)", y = NULL, colour = NULL) +
  theme(strip.placement = "outside")
ggsave("bilder/4_california.png", width = 8, height = 7, dpi = 150, bg = "white")

round(cor(bild3$arbeitslos, bild3$preis), 2)

# Bild 5: Hauspreise nach dem Hochpunkt in fuenf Laendern
library(readxl)
laender <- as.data.frame(read_excel("daten_roh/hp2602.xlsx", sheet = "RHPI"))
laender <- laender[!is.na(laender[, 2]), 1:27]
zeit    <- 1975 + (0:(nrow(laender) - 1)) / 4

bild5 <- NULL
for (land in c("US", "Germany", "Sweden", "New Zealand", "Canada")) {
  preis <- laender[[land]][zeit >= 2019]
  hoch  <- which.max(preis[1:16])
  preis <- preis[hoch:length(preis)]
  bild5 <- rbind(bild5, data.frame(land = land, jahre = (seq_along(preis) - 1) / 4,
                                   preis = (preis / preis[1] - 1) * 100))
}

ggplot(bild5, aes(x = jahre, y = preis, colour = land)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 0, linetype = "dashed") +
  labs(title = "House prices after the 2021/22 peak, adjusted for inflation",
       x = "Years after the peak", y = "Change in house prices since the peak (%)",
       colour = NULL)
speichern("5_countries")

# Bild 6: Woher kam das Geld der Baufirmen in China? (Zahlen wie in Skript 29)
geld <- data.frame(
  jahr   = rep(2020:2025, 3),
  quelle = rep(c("home buyers (deposits and mortgages)", "own funds", "bank loans"), each = 6),
  yuan   = c(66547 + 29976, 73946 + 32388, 49289 + 23815, 43202 + 21489, 33571 + 15661, 28089 + 12852,
             63377, 65428, 52940, 41989, 37746, 33149,
             26676, 23296, 17388, 15595, 15217, 14094) / 10000)

ggplot(geld, aes(x = factor(jahr), y = yuan, fill = quelle)) +
  geom_col(position = "dodge") +
  labs(title = "Where China's property developers got their money",
       x = "Year", y = "Trillion yuan", fill = NULL)
speichern("6_china_developers")

# Bild 7: Bay Area seit dem Hochpunkt, ohne und mit Inflation (wie Skript 31)
bucht <- merge(read.csv("daten_roh/SFXRSA.csv"), read.csv("daten_roh/CPIAUCSL.csv"),
               by = "observation_date")
bucht <- subset(bucht, observation_date >= "2022-05-01" & !is.na(CPIAUCSL))
real  <- bucht$SFXRSA / bucht$CPIAUCSL
bild7 <- rbind(
  data.frame(datum = as.Date(bucht$observation_date), art = "nominal",
             wert = (bucht$SFXRSA / bucht$SFXRSA[1] - 1) * 100),
  data.frame(datum = as.Date(bucht$observation_date), art = "adjusted for inflation",
             wert = (real / real[1] - 1) * 100))

ggplot(bild7, aes(x = datum, y = wert, colour = art)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = -10, linetype = "dashed") +
  labs(title = "San Francisco Bay Area: house prices since the peak in May 2022",
       x = "Year", y = "Change since May 2022 (%)", colour = NULL)
speichern("7_bay_area")
