zinsbindung <- data.frame(
  land  = c("US", "Germany", "Netherlands", "Denmark", "Australia",
            "Canada", "Ireland", "Portugal", "New Zealand", "Sweden"),
  jahre = c(25, 10, 10, 10, 3.5, 3.5, 3.5, 3.5, 3.5, 1))

test3 <- merge(gruppe, zinsbindung, by = "land")

ggplot(test3, aes(x = jahre, y = fall)) +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8) +
  labs(title = "Schützt eine lange Zinsbindung vor fallenden Preisen?",
       x = "Zinsbindung in Jahren (grobe Werte)",
       y = "Größter Rückgang der Hauspreise (%)", colour = NULL)

cor(test3$jahre, test3$fall)
ohne_usa <- subset(test3, land != "US")
cor(ohne_usa$jahre, ohne_usa$fall)
