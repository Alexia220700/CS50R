library(readr)
library(stringr)
library(dplyr)
library(ggplot2)

beatles <- read_file("lyrics/beatles.txt")

# Clean and create data frame in one pipeline
data_frame <- beatles |>
  str_to_lower() |>
  str_remove_all("[[:punct:]]") |>
  # replace one or more whitespace characters
  str_replace_all("\\s+", " ") |>
  str_trim() |>
  # one or more whitespace characters
  str_split("\\s+") |>
  unlist() |>
  as.data.frame() |>
  setNames("word") |>
  filter(word != "") |>
  count(word, name = "count") |>
  arrange(desc(count))

data_frame_filtered <- data_frame |>
  filter(count > 1)

print(paste("Total unique words:", nrow(data_frame)))

p <- ggplot(data_frame_filtered, aes(x = count, y = word)) +
  geom_col(fill = "navy", size = 0.6)+
  labs(
    title = "Word Frequency in Beatles Lyrics",
    x = "Count",
    y = "Word"
  ) +
  theme_classic()

ggsave(
  filename = "lyrics.png",
  plot = p,
  width = 1200,
  height = 900,
  units = "px"
)

