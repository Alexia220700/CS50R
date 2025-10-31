load("air.RData")

library(dplyr)
# update the tibble by sorting all rows by the emissions column,
# highest value to lowest
air <- air |>
  mutate(emissions = as.numeric(emissions)) |>
  filter(!is.na(emissions)) |>
  arrange(desc(emissions))

View(air)
any(is.na(air$emissions))
save(air, file = "2.RData")