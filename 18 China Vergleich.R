library(ggplot2)

fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="
for (reihe in c("QCNR628BIS", "QJPR628BIS", "QUSR628BIS")) {
  download.file(paste0(fred, reihe), paste0("daten_roh/", reihe, ".csv"))
}

ab_hochpunkt <- function(reihe, start, name) {
  x <- read.csv(paste0("daten_roh/", reihe, ".csv"))
  x <- subset(x, observation_date >= start)
  data.frame(krise = name,
             jahre = (seq_along(x[, 2]) - 1) / 4,
             preis = x[, 2] / x[1, 2] * 100)
}

china <- rbind(ab_hochpunkt("QCNR628BIS", "2021-07-01", "China ab 2021"),
               ab_hochpunkt("QJPR628BIS", "1991-01-01", "Japan ab 1991"),
               ab_hochpunkt("QUSR628BIS", "2006-01-01", "USA ab 2006"),
               ab_hochpunkt("QUSR628BIS", "2022-01-01", "USA ab 2022"))
china <- subset(china, jahre <= 10)

ggplot(china, aes(x = jahre, y = preis, colour = krise)) +
  geom_line(linewidth = 1) +
  geom_hline(yintercept = 100, linetype = "dashed") +
  scale_x_continuous(breaks = 0:10) +
  labs(title = "Hauspreise nach dem Hochpunkt (inflationsbereinigt)",
       x = "Jahre nach dem Hochpunkt", y = "Hochpunkt = 100", colour = NULL)

subset(china, jahre == 4.5)
