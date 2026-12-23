library(ggplot2)
nmdb <- read.csv(paste0("daten_roh/nmdb/",
                        "nmdb-outstanding-mortgage-statistics-national-census-areas-quarterly.csv"))
usa <- subset(nmdb, GEOID == "USA" & MARKET == "All Mortgages")

guenstig <- aggregate(VALUE1 ~ PERIOD, FUN = sum,
                      data = subset(usa, SERIESID %in% c("PCT_INTRATE_LT_3", "PCT_INTRATE_3_4")))
teuer <- subset(usa, SERIESID == "PCT_INTRATE_GE_6", select = c(PERIOD, VALUE1))

guenstig$kredit <- "unter 4 %"
teuer$kredit    <- "ab 6 %"
schutz <- rbind(guenstig, teuer)

ggplot(schutz, aes(x = PERIOD, y = VALUE1, colour = kredit, group = kredit)) +
  geom_line() +
  scale_x_discrete(breaks = paste0(2013:2026, "Q1")) +
  labs(title = "Laufende Hauskredite nach Zins",
       x = NULL, y = "% aller Kredite", colour = "Zins")

subset(schutz, PERIOD %in% c("2022Q1", "2026Q3"))
