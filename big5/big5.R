# read tsv file
tests <- read.table("tests.tsv", sep="\t", header = TRUE)

# adding an increment operator to keep track of the cell in the column
i <- 1
# convert gender column from numeric to text representation
for (person_gender_numeric in tests$gender){
  if (person_gender_numeric == 0){
    person_gender_text <- "Unanswered"
  }
  else if (person_gender_numeric == 1){
    person_gender_text <- "Male"
  }
  else if (person_gender_numeric == 2){
    person_gender_text <- "Female"
  }
  else if (person_gender_numeric == 3){
    person_gender_text <- "Other"
  }
  tests$gender[i] <- person_gender_text

  # updating the increment operator for the next cell
  i <- i + 1
}

# compute test results
# 1st sum the values of the relevant columns
#sum_extroversion <- E1 + E2 + E3
#sum_neuroticism <- N1 + N2 + N3
#sum_agreeableness <- A1 + A2 + A3
#sum_conscientiousness <- C1 + C2 + C3
#sum_openness <- "O1" + "O2" + "O3"

# add columns for test results
# Sum the values of the relevant columns
# Divide by the maximum possible sum for those columns (which is 15!)
# Round the test results to 2 decimal places using a function called round
tests$extroversion <- round((tests$E1 + tests$E2 + tests$E3)/15, digits = 2)
tests$neuroticism <- round((tests$N1 + tests$N2 + tests$N3)/15, digits = 2)
tests$agreeableness <- round((tests$A1 + tests$A2 + tests$A3)/15, digits = 2)
tests$conscientiousness <- round((tests$C1 + tests$C2 + tests$C3)/15, digits = 2)
tests$openness <- round((tests$"O1" + tests$"O2" + tests$"O3")/15, digits = 2)

# save as csv file
write.csv(tests, "analysis.csv", row.names = FALSE)