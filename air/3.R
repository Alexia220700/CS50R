load("air.RData")

library(dplyr)
# choose one county and filter based on that
air <- air |>
  # OR - Curry
  filter(county == "OR - Curry")

View(air)

save(air, file = "3.RData")



