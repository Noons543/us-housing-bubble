neubau_land <- data.frame(
  land   = c("Australia", "Luxembourg", "Canada", "New Zealand", "Sweden", "Denmark",
             "Ireland", "Netherlands", "US", "Germany", "Slovenia", "Portugal"),
  gebaut = c(79, 57, 55, 54, 49, 39, 38, 38, 36, 33, 26, 18))

test4 <- merge(gruppe, neubau_land, by = "land")

ggplot(test4, aes(x = gebaut, y = fall)) +
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE) +
  geom_point(aes(colour = ausgang), size = 2) +
  geom_text(aes(label = land), size = 3, vjust = -0.8) +
  labs(title = "Fallen die Preise stärker, wo mehr gebaut wurde?",
       x = "Neue Wohnungen in zehn Jahren (pro 1.000 Einwohner)",
       y = "Größter Rückgang der Hauspreise (%)", colour = NULL)

cor(test4$gebaut, test4$fall)
