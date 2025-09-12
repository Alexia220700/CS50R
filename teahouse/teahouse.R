# user input
flavor <- readline("Flavor(Light/Bold): ")

# user input
caffeine <- readline("Caffeine (Yes/No): ")

# check if it's the correct input
while(flavor != "Light" && flavor!="Bold"){
  flavor <- readline("You should answer with Light or Bold: ")
}

# check if it's the correct input
while(caffeine != "Yes" && caffeine!="No"){
  caffeine <- readline("You should answer with Yes or No: ")

}

# match the types of teas with the descriptions and give opinion based on user input
if(caffeine == "Yes"){
  if(flavor == "Light"){
    print("I recommend green tea with caffeine and a light flavor.")
  }
  else if (flavor == "Bold"){
    print("I recommend black tea with Caffeine and a Bold Flavor.")
  }
}else if(caffeine == "No"){
  if(flavor == "Light"){
    print("I recommend chamomile tea without Caffeine and a Light Flavor.")
  }
  else if (flavor == "Bold"){
    print("I recommend rooibos tea without Caffeine and a Bold Flavor.")
  }
}
