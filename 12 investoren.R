library(ggplot2)

haushalte <- data.frame(
  zeitraum = rep(c("2010 bis 2019", "2019 bis 2025"), each = 2),
  gruppe   = rep(c("Eigentümer", "Mieter"), times = 2),
  zuwachs  = c(78724862 - 74873372, 44077990 - 39694047,
               87511734 - 78724862, 46551688 - 44077990) / 1e6)

ggplot(haushalte, aes(x = zeitraum, y = zuwachs, fill = gruppe)) +
  geom_col(position = "dodge") +
  geom_text(aes(label = round(zuwachs, 1)), vjust = -0.5,
            position = position_dodge(width = 0.9)) +
  labs(title = "Zuwachs an Haushalten", x = NULL, y = "Millionen", fill = NULL)
