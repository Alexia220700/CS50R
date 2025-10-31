library(dplyr)
library(readr)

load("air.RData")

air <- air |>
  filter(!is.na(emissions)) |>                    # remove missing values
  group_by(county) |>                             # per county
  slice_max(order_by = emissions, n = 1, with_ties = FALSE) |> # take top emission
  ungroup() |>                                    # remove grouping
  arrange(desc(emissions))                        # sort overall

save(air, file = "5.RData")

View(air)