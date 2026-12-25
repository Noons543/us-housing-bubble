# Lohn und Hauspreise, mit und ohne Inflation (1. Quartal 2007 bis 3. Quartal 2026)
fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
lade <- function(id) {
  datei <- paste0("daten_roh/", id, ".csv")
  if (!file.exists(datei)) download.file(paste0(fred, id), datei)
  read.csv(datei)
}
lohn      <- lade("LES1252881500Q")   # Wochenlohn in Dollar, ohne Inflation herauszurechnen
lohn_real <- lade("LES1252881600Q")   # derselbe Lohn nach Inflation
haus      <- lade("CSUSHPISA")
cpi       <- lade("CPIAUCSL")

# Mittelwert der drei Monate eines Quartals; der Lohn hat nur einen Wert pro Quartal
quartal <- function(x, start) {
  monate <- format(seq(as.Date(start), by = "month", length.out = 3), "%Y-%m-%d")
  mean(x[x$observation_date %in% monate, 2], na.rm = TRUE)
}
anstieg <- function(alt, neu) round((neu / alt - 1) * 100)

a <- "2007-01-01"
b <- "2026-07-01"
data.frame(
  was = c("Lohn", "Hauspreise"),
  in_dollar = c(anstieg(quartal(lohn, a), quartal(lohn, b)),
                anstieg(quartal(haus, a), quartal(haus, b))),
  nach_inflation = c(anstieg(quartal(lohn_real, a), quartal(lohn_real, b)),
                     anstieg(quartal(haus, a) / quartal(cpi, a), quartal(haus, b) / quartal(cpi, b))))
