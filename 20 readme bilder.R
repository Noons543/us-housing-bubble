# Erzeugt die vier Bilder fuer die README (englische Beschriftung).
# Rechnet genauso wie die Skripte 02, 13, 17 und "vergleich in CA".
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
  data.frame(datum = preise$datum, wert = preise$CSUSHPISA / preise$CSUSHPISA[1] * 100,
             art = "nominal"),
  data.frame(datum = preise$datum, wert = real / real[1] * 100,
             art = "adjusted for inflation"))

ggplot(bild1, aes(x = datum, y = wert, colour = art)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 100, linetype = "dashed") +
  labs(title = "US house prices since 2007", x = NULL,
       y = "January 2007 = 100", colour = NULL)
speichern("1_house_prices")

# Bild 2: Monatsrate im Verhaeltnis zum Lohn
jahre <- as.character(2005:2026)
preis <- jahr_mittel("CSUSHPISA")[jahre] / jahr_mittel("CPIAUCSL")[jahre]
zins  <- jahr_mittel("MORTGAGE30US")[jahre] / 100 / 12
last  <- preis * zins / (1 - (1 + zins)^-360) / jahr_mittel("LES1252881600Q")[jahre]
bild2 <- data.frame(jahr = 2005:2026, last = as.numeric(last / last["2007"] * 100))

ggplot(bild2, aes(x = jahr, y = last)) +
  geom_line(linewidth = 1, colour = "steelblue") +
  geom_hline(yintercept = 100, linetype = "dashed") +
  labs(title = "Mortgage payment on a new purchase, relative to wages", x = NULL,
       y = "2007 = 100 (higher = less affordable)")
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
       y = "House prices, 2007 to 2012 (%)")
speichern("3_unemployment_states")

# Bild 4: Kalifornien in drei Krisen
ca <- jahr_mittel("staaten/CASTHPI")
verlauf <- function(start, name) {
  werte <- ca[as.character(start:(start + 6))]
  data.frame(krise = name, jahre = 0:6, preis = as.numeric(werte / werte[1] * 100))
}
bild4 <- rbind(verlauf(1990, "from 1990"), verlauf(2006, "from 2006"),
               verlauf(2019, "from 2019 (Covid)"))

ggplot(bild4, aes(x = jahre, y = preis, colour = krise)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 100, linetype = "dashed") +
  scale_x_continuous(breaks = 0:6) +
  labs(title = "California: house prices after the start of three downturns",
       x = "Years after start", y = "Start = 100 (nominal)", colour = NULL)
speichern("4_california")

round(cor(bild3$arbeitslos, bild3$preis), 2)
