books <- read.csv("books.csv")

authors <- read.csv("authors.csv")

# 1ST: THE WRITER wants Mia Morgan's exclusive book
# find the book by author's name in books.csv
# check if there are any books by Mia Morgan
any(books$author == "Mia Morgan")
# get index of author Mia Morgan
which(books$author == "Mia Morgan")
# print title for index 36
print(books$title[36])


# 2ND: THE MUSICIAN is looking for a book on the topic of music from 1613
# see if there are any books from 1613
any(books$year == 1613 & books$topic == "Music")
# get index of it
which(books$year == 1613 & books$topic == "Music")
# find it by looking for the index
print(books$title[296])


# 3RD: THE TRAVELER
# two possible author names: Lysandra Silverleaf or Elena Petrova
# the year in which the book was published: 1775

# check if there is any book published by the first author in 1775
any(books$year == 1775 & books$author == "Lysandra Silverleaf")
# returned TRUE

# check if there is any book published by the second author in 1775
any(books$year == 1775 & books$author == "Elena Petrova")
# returned false => first author is the one that wrote the book

# find index
which(books$year == 1775 & books$author == "Lysandra Silverleaf")

# print name of the book
print(books$title[57])


# 4TH: THE PAINTER
# book on the topic of art
# probably between 200 and 300 pages
# published in either 1990 or 1992, but absolutely not 1991

# find the year the book was published based on description of reader
any(books$topic == "Art" & books$pages >= 200 & books$pages <=300 & books$year == 1990)
#returned False
any(books$topic == "Art" & books$pages >= 200 & books$pages <=300 & books$year == 1992)
# returned True => year of publishing is 1992

# find index
which(books$topic == "Art" & books$pages >= 200 & books$pages <=300 & books$year == 1992)
# print title
print(books$title[15])


# 5TH: THE SCIENTIST
# the book with “Quantum Mechanics” in the title
# grepl - function like % in SQL
any(grepl("Quantum Mechanics", books$title))
# returned True

#get index
which(grepl("Quantum Mechanics", books$title))

# print title
print(books$title[97])


# 6TH: THE TEACHER
# book on the topic of education
# published in the 1700s
# can’t recall the author
# they hailed from the town of Zenthia

which(authors$hometown == "Zenthia")
# 142 - Jack Parker
print(authors$author[142])
# 161 - Kenji Sato
print(authors$author[161])

any(books$author == "Jack Parker" & books$topic == "Education")
# True => book is written by Jack Parker
any(books$author == "Kenji Sato" & books$topic == "Education")
# False => eliminate author

which(books$author == "Jack Parker" & books$topic == "Education" & 1700 <= books$year & books$year < 1800)
# 542 index

print(books$title[542])
