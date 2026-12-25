library(ggplot2)

download.file("https://fred.stlouisfed.org/graph/fredgraph.csv?id=ATNHPIUS41940Q",
              "daten_roh/ATNHPIUS41940Q.csv")
sj    <- read.csv("daten_roh/ATNHPIUS41940Q.csv")
preis <- sj$ATNHPIUS41940Q
n     <- length(preis)

# Veraenderung in einem Jahr = 4 Quartale
jahr <- (preis[5:n] / preis[1:(n - 4)] - 1) * 100
k    <- length(jahr)

# Was geschah im Jahr danach, wenn die Preise vorher leicht gefallen sind (0 bis -5 %)?
vorher  <- jahr[1:(k - 4)]
danach  <- jahr[5:k]
aehnlich <- danach[vorher > -5 & vorher < 0]

ggplot(data.frame(aehnlich), aes(x = aehnlich)) +
  geom_histogram(binwidth = 2, boundary = 0, fill = "steelblue", colour = "white") +
  geom_vline(xintercept = median(aehnlich), linetype = "dashed") +
  labs(title = "San José: Was kam nach einem leichten Rückgang?",
       x = "Preisänderung im Jahr danach (%)", y = "Anzahl Quartale")

round(jahr[k], 1)                 # letztes Jahr
length(aehnlich)
round(quantile(aehnlich), 1)      # Minimum, 25 %, Mitte, 75 %, Maximum

# Seit dem Hochpunkt 2022, ohne und mit Inflation
inflation <- read.csv("daten_roh/CPIAUCSL.csv")
quartal <- function(monate) mean(inflation$CPIAUCSL[inflation$observation_date %in% monate])
teurer  <- quartal(c("2026-07-01", "2026-08-01", "2026-09-01")) /
           quartal(c("2022-04-01", "2022-05-01", "2022-06-01"))
seit    <- preis[sj$observation_date == "2026-07-01"] / preis[sj$observation_date == "2022-04-01"]
round((seit - 1) * 100, 1)
round((seit / teurer - 1) * 100, 1)
