library(ggplot2)
library(readxl)

laender <- as.data.frame(read_excel("daten_roh/hp2602.xlsx", sheet = "RHPI"))
laender <- laender[!is.na(laender[, 2]), 1:27]
zeit    <- 1975 + (0:(nrow(laender) - 1)) / 4
ende    <- nrow(laender)

booms <- NULL
for (land in names(laender)[-1]) {
  preis  <- laender[[land]]
  q      <- 21:ende
  boom_q <- q[preis[q] / preis[q - 20] >= 1.25]
  if (length(boom_q) == 0) next
  
  nummer <- cumsum(c(TRUE, diff(boom_q) > 20))
  for (i in unique(nummer)) {
    start   <- min(boom_q[nummer == i])
    schluss <- max(boom_q[nummer == i])
    danach  <- preis[start:min(schluss + 20, ende)]
    booms <- rbind(booms, data.frame(
      land   = land,
      start  = zeit[start],
      ende   = zeit[schluss],
      fall   = (min(danach / cummax(danach)) - 1) * 100,
      fertig = schluss + 20 <= ende))
  }
}

booms$ausgang <- ifelse(booms$fall <= -10, "Crash",
                        ifelse(booms$fertig, "kein Crash", "noch offen"))
table(booms$ausgang)

ggplot(booms, aes(x = ende, y = fall, colour = ausgang)) +
  geom_hline(yintercept = -10, linetype = "dashed") +
  geom_point(size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8, show.legend = FALSE) +
  labs(title = "Was passierte nach einem Preis-Boom?",
       x = "Ende des Booms", y = "Größter Rückgang danach (%)", colour = NULL)
