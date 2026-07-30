# Defining Vectors

sid <- c(101, 102, 103, 104)

print(sid)


sage <- c(20, 20, 21, 19)

sdb <- c(sid, sage)

print(sdb)

class(sdb)

typeof(sdb)

as.data.frame(sdb)

object.size(sid)



typeof(c)
class(c)

sid[2:3]

sid[c(TRUE, FALSE, FALSE, TRUE)]


c <- c(1, 2.5, "h")

typeof(c)
class(c)

# Defining Lists
d <- list(1, 2.5, "h")
typeof(d)
class(d)

# Defining the hierarchy of Different Data Types
e <- c(TRUE)
typeof(e)
class(e)

# Usage of Factors

gender <- factor(c("Male", "Female", "Female", "Male", "Male"))
levels(gender)
typeof(gender)
class(gender)

blood_group <- factor(c("A", "O", "AB"), levels = c("A", "B", "AB", "O"))

print(blood_group)
levels(blood_group)


# Examples of Lists

patient <- list(Id = 101, 
                Name = "Rahul", 
                Age = 26, 
                Disease = "Healthy", 
                Health_Index = c(10.2, 5.4, 11.3, 17.8))
typeof(patient)
class(patient)


patient$Id

patient$Health_Index

patient$Health_Index[2]


# Defining Data Frames

sid
sname <- c("Ram", "Atul", "Sohini", "Srija")

sdb <- data.frame(sid, sname, sage)


sdb$sid[2]
sdb$sname[2]

