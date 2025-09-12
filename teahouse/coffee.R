file.create("coffee.R")

coffee <- readline("Would you like a coffee (Yes/ No)? ")
milk <- readline("Would you like some milk in the coffee(Yes/ No)? ")
pumpkin_spice <- readline("Would you like some pumpkin_spice in the coffee(Yes/ No)? ")

while(coffee != "Yes" && coffee != "No"){
  coffee <- readline("You should answer with Yes or No: ")
}

while(pumpkin_spice != "Yes" && pumpkin_spice !="No"){
  pumpkin_spice <- readline("You should answer with Yes or No: ")

}

while(milk != "Yes" && milk !="No"){
  milk <- readline("You should answer with Yes or No: ")

}

# PART 2: SETTING UP SHOP, MY IDEA

# user has the option to refuse coffee
if(coffee == "No"){
  print("No coffee for you then.")
  break
}

if(milk =="No"){
  print("I recommend you an espresso or a normal coffee.")
  break
}


if(coffee == "Yes"){
  if(milk == "Yes"){
    if(pumpkin_spice == "Yes"){
      print("I recommend you a pumpkin spiced latte.")
    } else{
      print("I recommend you a cappuccino.")
    }
  } else {
    print("I recommend you an espresso or a normal coffee.")
  }
}