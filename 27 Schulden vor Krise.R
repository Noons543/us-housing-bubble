library(ggplot2)

fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
for (reihe in c("QCNHAM770A", "QCNNAM770A", "QJPHAM770A",
                "QJPNAM770A", "QUSHAM770A", "QUSNAM770A")) {
  download.file(paste0(fred, reihe), paste0("daten_roh/", reihe, ".csv"))
}

zuwachs <- function(reihe, vorher, hochpunkt, krise, wer) {
  x <- read.csv(paste0("daten_roh/", reihe, ".csv"))
  data.frame(krise = krise, wer = wer,
             plus = x[x$observation_date == hochpunkt, 2] -
               x[x$observation_date == vorher, 2])
}

schulden <- rbind(
  zuwachs("QJPHAM770A", "1986-01-01", "1991-01-01", "Japan 1991", "Haushalte"),
  zuwachs("QJPNAM770A", "1986-01-01", "1991-01-01", "Japan 1991", "Firmen"),
  zuwachs("QUSHAM770A", "2001-01-01", "2006-01-01", "USA 2006",   "Haushalte"),
  zuwachs("QUSNAM770A", "2001-01-01", "2006-01-01", "USA 2006",   "Firmen"),
  zuwachs("QCNHAM770A", "2016-07-01", "2021-07-01", "China 2021", "Haushalte"),
  zuwachs("QCNNAM770A", "2016-07-01", "2021-07-01", "China 2021", "Firmen"),
  zuwachs("QUSHAM770A", "2017-01-01", "2022-01-01", "USA 2022",   "Haushalte"),
  zuwachs("QUSNAM770A", "2017-01-01", "2022-01-01", "USA 2022",   "Firmen"))

ggplot(schulden, aes(x = krise, y = plus, fill = wer)) +
  geom_col(position = "dodge") +
  geom_hline(yintercept = 0) +
  labs(title = "Wer hat vor dem Hochpunkt Schulden aufgebaut?",
       x = NULL, y = "Veränderung in 5 Jahren (Prozentpunkte des BIP)", fill = NULL)

schulden
