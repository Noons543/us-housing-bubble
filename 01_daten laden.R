fred <- "https://fred.stlouisfed.org/graph/fredgraph.csv?id="

download.file(paste0(fred, "CPIAUCSL"),     "daten_roh/CPIAUCSL.csv")
download.file(paste0(fred, "CUSR0000SEHA"), "daten_roh/CUSR0000SEHA.csv")
download.file(paste0(fred, "RHVRUSQ156N"),  "daten_roh/RHVRUSQ156N.csv")

cpi <- read.csv("daten_roh/CPIAUCSL.csv")
tail(cpi)
colSums(is.na(cpi))
