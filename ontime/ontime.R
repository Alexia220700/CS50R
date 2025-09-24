# 1. prompt user to enter a route
route <- readline("Which route do you intend to take?" )

rail <- read.csv("rail.csv")
bus <- read.csv("bus.csv")

# remove NAs
bus <- na.omit(bus)
rail <- na.omit(rail)

bus_peak <- 0
bus_off_peak <- 0
rail_peak <- 0
rail_off_peak <- 0

nr_index_bus_peak <- 0
nr_index_bus_offpeak <- 0
nr_index_rail_peak <- 0
nr_index_rail_offpeak <- 0



# calculate mean function
calculate_mean <- function(numerator, denominator){
  return(numerator/denominator)
}


# 2.Outputs the mean reliability for all services along that route.
# Output two means: one for peak hours and one for off-peak hours


# prompt the user until he gives a good route
while(!route %in% bus$route & !route %in% rail$route){
    route <- readline("Enter a valid route: ")
}

# check if the route is for a bus/rail
# get the index of each route
# calculate the mean for it and sum it with all the indexes of that route
# keep count of how many indexes are
if(route %in% bus$route){
  #take the indexes of the routes (as a vector)
  index <- which(bus$route == route)

  for(i in index){
    if(bus$peak[i] == "PEAK"){
      bus_peak <- bus_peak + calculate_mean(bus$numerator[i], bus$denominator[i])
      nr_index_bus_peak <- nr_index_bus_peak + 1

    }else if(bus$peak[i] == "OFF_PEAK"){
      bus_off_peak <- bus_off_peak + calculate_mean(bus$numerator[i], bus$denominator[i])
      nr_index_bus_offpeak <- nr_index_bus_offpeak + 1
      }
  }


}else if(route %in% rail$route){
  index <- which(rail$route == route)

  for (i in index){
    if(rail$peak[i] == "PEAK"){
      rail_peak <- rail_peak + calculate_mean(rail$numerator[i], rail$denominator[i])
      nr_index_rail_peak <- nr_index_rail_peak + 1

    }else if(rail$peak[i] == "OFF_PEAK"){
      rail_off_peak <- rail_off_peak + calculate_mean(rail$numerator[i], rail$denominator[i])
      nr_index_rail_offpeak <- nr_index_rail_offpeak + 1
      }
  }
}

# divide the mean by indexes
# make the number as "93", not 0.93
if(nr_index_bus_peak != 0){
  bus_peak <- bus_peak/nr_index_bus_peak*100
}

if(nr_index_bus_offpeak != 0){
  bus_off_peak <- bus_off_peak/nr_index_bus_offpeak*100
}

if(nr_index_rail_peak != 0){
  rail_peak <- rail_peak/nr_index_rail_peak*100
}

if(nr_index_rail_offpeak){
  rail_off_peak <- rail_off_peak/nr_index_rail_offpeak*100
}


# output the correct data based on chosen route (bus/rail)
if(bus_peak != 0 & bus_off_peak != 0){
  cat(paste("On time ", round(bus_peak, digits = 0),"%", sep = ""))
  cat(paste("On time ", round(bus_off_peak, digits = 0),"%", sep = ""))
}else if(rail_peak != 0 & rail_off_peak != 0){
  cat(paste("On time ", round(rail_peak, digits = 0),"%", sep = ""))
  cat(paste("On time ", round(rail_off_peak, digits = 0),"%", sep = ""))
}

