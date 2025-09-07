# get CSV file name from command line arguments
args <- commandArgs(trailingOnly = TRUE)

# checks if no arguments were passed
if (length(args) == 0) {
  # ask user for input
  csv <- readline("Enter a CSV file please: ")
} else {
  # if the user input a CSV file, take the first one as the filename
  csv <- args[1]
}

# read the CSV file into a data frame
csv <- read.csv(csv)

# calculating the total number of pit stops/rows
total_pit_stops <- as.numeric(nrow(csv))

# output total number of pit stops, 28
print(total_pit_stops)

# find the shortest pit stop
# min value is initialized with infinity
min_value <- as.numeric(Inf)
# loop through the values and find the shortest pit stop
for(value in csv$time){
  value <- as.numeric(value)
  if(value < min_value){
    min_value <- value
  }
}
print(min_value)

# find the duration of the longest pit stop
max_value <- as.numeric(0)

for(value1 in csv$time){
  value1 <- as.numeric(value1)
  if(value1 > max_value){
    max_value <- value1
  }
}

print(max_value)

# calculate total time spent on pit stops
total_time <- sum(as.numeric(csv$time))
print(total_time)



