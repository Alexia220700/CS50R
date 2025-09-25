calculate_growth_rate <- function(years, visitors) {
  # Calculate yearly growth of visitors

  index <- length(years)  # Latest year is the last element

  # 1 difference between nr visitors in latest year and first year
  visitors <- visitors[index] - visitors[1]


  # 2 difference between the latest year and the first year
  years <- years[index] - years[1]

  average <- visitors / years

  return(average)

  }

predict_visitors <- function(years, visitors, year) {
  # Predict visitors in given year
  average <- calculate_growth_rate(years, visitors)

  latest_index <- length(years)

  visitors <- visitors[latest_index] + (average * (year - years[latest_index]))

  return(visitors)
}

visitors <- read.csv("visitors.csv")

year <- as.integer(readline("Year: "))

if(year <= 2002){
  stop("No prediction for years <= 2002")
}

predicted_visitors <- predict_visitors(visitors$year, visitors$visitors, year)


cat(paste0(predicted_visitors, " million visitors\n"))
