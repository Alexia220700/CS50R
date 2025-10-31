library(lubridate)
library(dplyr)
library(stringr)
library(ggplot2)

virtual_pet <- read.csv("behavior_log.csv")

virtual_pet <- virtual_pet |>
  # remove the hh:mm part, only keep the date
  mutate(
    timestamp = as.character(as.Date(timestamp))
  ) |>
  # filter to only see 2025-10-15 data
  filter(timestamp == "2025-10-15")

p <- ggplot(virtual_pet, aes(x = inactive_time, y = happiness)) +
  geom_line(color = "blue", size = 0.5) +
  # prevent overplotting
  geom_jitter(color = "navy", size = 1.5) +
  scale_y_continuous(
    limits = c(75 , 87),
    breaks = seq(74, 87, by = 1)  # Show every integer from 74 to 87
    ) +
  scale_x_continuous(
    limits = c(0, 80),
    breaks = c(seq(0, 69, by = 10), seq(70, 80, by = 5))
    ) +
  labs(
    title = "Virtual Pet Happiness(2025-10-15)",
    x = "Inactive Time",
    y = "Happiness Level"
  ) +
  theme_classic() +
  geom_hline(linetype = 2, yintercept = 80, color = "darkorchid")

ggsave(
  file = "visualization.png",
  plot = p,
  height = 900,
  width = 1200,
  units = "px"
)

