# Vector Manipulationn
# Accessing vector elements using negative indexing

a <- c(10:20)

a[-2]
a
a[c(-2,-3)]
# Performed Operations: Addition, Subtraction, Multiplication, Integer Division, Float Division, Modulo Division
a <- c(4,7,9,12,8,3)
b <- c(2,3,5,7,8,5)
length(a)
length(b)
add <- a+b
sub <- a-b
mul <- a*b
div <- a/b
cat("Addition: ", add,
    "\nSubtraction: ", sub,
    "\nMultiplication: ", mul,
    "\nFloat Div: ", div,
    "\nInteger Div: ", (a %/% b),
    "\nModulo Div: ", (a %% b))

# if we apply arithmetic operators to two vectors of unequal length, then the elements of the shorter vector are recycled to complete the operators.
a <- c(4,7,9,12,8, 4)
b <- c(2,3)
add <- a+b
sub <- a-b
mul <- a*b
div <- a/b
cat("Addition: ", add,
    "\nSubtraction: ", sub,
    "\nMultiplication: ", mul,
    "\nFloat Div: ", div,
    "\nInteger Div: ", (a %/% b),
    "\nModulo Div: ", (a %% b))

# Elements in a vector can be sorted using the sort() function.
a <- c(9,3,5,8,1,6,5)
sort(a)
sort_increasing <- sort(a, decreasing =  F)
sort_increasing
sort_decreasing <- sort(a, decreasing = T)
sort_decreasing
a <- c("Srinivas","DataHills","Analysis","MachineLearning")
sort <- sort(a)
sort
rev_sort <- sort(a,decreasing=TRUE)
rev_sort
# Vector Subsetting
##Extracting the required fields , rows from the R Subject

# Syntax
##vector[position / logical index / negative index / name]
a <- c("DataScience","DataAnalysis","MachineLearning","R","Python","Weka")
a[2]
a[4]
a[2:5]


# Accessing vector elements using position
# Here [ ] brackets are used for indexing.
# Indexing starts with position 1.
a[2,4]	# Error
a[c(2,4)]
a[c(1,4,5)]

course <- a[c(1,4,5)]

# Accessing vector elements using logical indexing

a
a[c(TRUE,FALSE,TRUE,FALSE,TRUE,FALSE)]
a[c(T,T,T,F,F,F)]
a[T]
a[F]
a[c(T,F)]
a[c(F,T)]
b <- seq(1, 100)
b[c(T, F)]
b[c(F, T)]
b[c(T, F, T)]

# Accessing vector elements using name
a <- c(a="DataScience",b="DataAnalysis",c="MachineLearning",d="R",e="Python",f="Weka")
a[2] # accessing by index
a[b]	# Error
a["b"] # accessing by index variable
a["d","e"] 	# Error
a["a" : "d"] # Error
a[1:4]
a[c("d","e")]
a[c("-d","-e")]	# Error
a[c(-"d",-"e")]	# Error
a[-c("d","e")]	# Error


# FACTORS:
#========

#  --> Factors represent categorical values.

# --> Factors are the data objects which are used to categorize the data and store it as levels.

# --> By default, if the levels are not supplied by the user, then R will generate the set of unique values in the vector, sort these values alphanumerically and use them as the levels.

# --> Factors can store both strings and integers. 

# --> Factors are useful in the columns which have a limited number of unique values. Like "Yes", "No" and "Good", "Bad" etc. 

# --> Factors are useful in data analysis for statistical modeling.

# --> Factors are created using the factor() function.


# Create a vector as input.

gender <- c("M","F","M","M","F","F","F","M","F","M")
length(gender)
is.factor(gender)
typeof(gender)	#character
class(gender)	#character

# Apply the factor function.

gender_f <- factor(gender)
is.factor(gender_f)
typeof(gender_f)	#integer
class(gender_f)		#factor
levels(gender_f)
print(gender)
print(gender_f)
str(gender_f)

# Changing Order Levels & Creating Labels:
# ----------------------------------------

# If we want to change the ordering of levels, specify levels manually:


gender_f <- factor(gender, levels = c("M", "F"))

levels(gender_f)
print(gender_f)
str(gender_f)
gender_f <- factor(gender,levels=c("M","F"),ordered=TRUE)
print(gender_f)
str(gender_f)
gender_f <- factor(gender,levels=c("M","F"),labels=c("Male","Female"))
print(gender_f)

gender_f <- factor(gender,levels=c("M","F"),labels=c("Male","Female"),ordered=T)
print(gender_f)


# Generating Factor Levels
# ------------------------

# --> We can generate factor levels using the gl() function. 
# --> It takes two integers as input: 
#     n = number of levels
#     k = number of replications of each level

# Syntax:
# gl(n, k, labels)

# Example:

speed <- c("high", "low", "medium", "low", "high", "low")


speed <- c("high","low","medium","low","high","low")
typeof(speed)	#character
class(speed)
speed_f <- factor(speed)
typeof(speed_f)
class(speed_f)
speed_f <- factor(speed,levels=c("low","medium","high"))
speed_f <- factor(speed,levels=c("low","medium","high"),ordered=T)
str(speed_f)
print(speed_f)
data <- c("E","W","E","N","N","E","W","W","W","E","N")
print(data)
is.factor(data)
data_f <- factor(data)
print(data_f)
is.factor(data_f)


# Apply the factor function with required order of the level.

data_f2 <- factor(data_f,levels = c("E","W","N"))
print(data_f2)
data_f2 <- factor(data_f,levels = c("E","W","N"), ordered= TRUE)
print(data_f2)
str(data_f2)
grades <- c(1,2,3,4,4,3,1,2,1,2,3)
grades_f <- factor(grades)
grades
grades_f
str(grades_f)
grades_f <- factor(grades,levels=c(3,1,4,2),ordered=TRUE)
str(grades_f)
is.factor(grades)	#False
is.factor(grades_f)	#True
Weekdays <- factor(c("Sunday","Monday", "Tuesday", "Wednesday","Thursday","Friday", "Saturday"))
print(Weekdays)
Weekdays <- factor(Weekdays, levels=c("Sunday","Monday", "Tuesday", "Wednesday", "Thursday", "Friday","Saturday"), ordered=TRUE)
print(Weekdays)
Weekend <- subset(Weekdays, Weekdays == "Saturday" | Weekdays == "Sunday")
print(Weekend)
is.factor(Weekdays)
is.factor(Weekend)


# When a level of the factor is no longer used, we can drop it using the droplevels() function:

Weekend <- droplevels(Weekend)
print(Weekend)


# Lists:
# ======
# --> Single dimensional object with hetrogeneous data types.
# --> To create a list use function list().

# Create a list containing character, complex, double, integer and logical.
a <- list("DataHills",2+3i,10,20L,TRUE)

# to check the internal storage of a
typeof(a)
# to check the internal storage of each value in a
# lapply(a,FUN=typeof)

# sapply(a,FUN=typeof)

# or

# lapply(a,typeof)	# list of values

# sapply(a,typeof)	# vector of values


a <- list("DataHills",2+3i,10,20L,TRUE)
typeof(a)
a[3]
a[c(1:3)]



lapply(a,FUN=typeof)
sapply(a,FUN=typeof)
typeof(lapply(a,FUN=typeof))
typeof(sapply(a,FUN=typeof))
lapply(a,typeof) # list of values
sapply(a,typeof) # vector of values

# homework: to find out the examples of tapply.


# --> Lists are the R objects which contain elements of different types like
#Characters, Complex, Double, Integer, Logical, Vector, Matrix, Function and another list inside it.


# Create a list containing vectors
a <- list(c(1,2,3),c("A","B","C"),c("R","Python","Weka"),c(10000,8000,6000))
print(a)
typeof(a)
lapply(a,typeof)

# Create a list containing characters, vector, double
b <- list("DataHills","Srinivas",c(10,20,30),15.5)
print(b)
typeof(b)
lapply(b, typeof)
matrix(c(1,2,3,4,5,6), nrow = 3)
matrix(c(1,2,3,4, 5, 6), ncol = 3)
matrix(c(1,2,3,4, 5), ncol = 3)
# Create a list containing a vector, matrix, fucntion and list.
c <- list(c(10,20,30),matrix(c(1,2,3,4),nrow=2),search(),list("DataHills",9292005440))
print(c)
typeof(c)
lapply(c, typeof)

# Naming List Elements:
# =====================

# --> The list elements can be given names and they can be accessed using these names.

b <- list(Name1="DataHills",Name2="Srinivas",vector_values=c(10,20,30),single_value=15.5)
print(b)
b$Name1
typeof(b)
typeof(b$Name1)
typeof(b$single_value)
typeof(b$vector_values)
c <- list(c(10,20,30),matrix(c(1,2,3,4),nrow=2),search(),list("DataHills",9292005440))
print(c)
names(c) <- c("values","mat","fun","inner_list")
c$fun
c$inner_list
typeof(c$mat)


# List Manipulation, Sub-Setting and Merging
# Subsetting List Elements:
# =========================

# --> Extracting the required element in the list using position of the list.

# --> In case of named list it can also be accessed using the names.


sales1 <- list(10,"DataScience","Srinivas",18000,"3Months")
length(sales1)
print(sales1)
print(sales1[1])
print(sales1[3])
print(sales1[c(1,2,3)])
print(sales1[1:3])
sales1[-4]
print(sales1[-4])
print(sales1[c(-1,-5)])
sales1[-c(1, 5)]
names(sales1)
names(sales1) <- c("cid","cname","trainer","fee","duration")
names(sales1)
print(sales1)
print(sales1["cid"])
print(sales1$cid)
print(sales1$trainer)
sales1["T"]
sales1[c(T,F,T,F,T)]


# Manipulating List Elements:
# ===========================

# --> in vector we can add, delete & update elements.
a <- c(10,20,30)

print(a)
# Add a new element at the end of the vector by using position
a[4] <- 40

print(a)
# Update the 2nd element of the vector by using position
a[2] <- 2

print(a)
# Delete the 2nd element of the vector by using position
a <- a[-2]

print(a)

a <- c(10,20,30)

names(a) <- c("A","B","C")
# Add a new element at the end of the vector by using name
a["D"] <- 40

print(a)
# Update the 2nd element of the vector by using name
a["B"] <- 2

print(a)

# --> Similary in list also we can add, delete & update elements.

sales1 <- list(10,"DataScience","Srinivas",18000,"3Months")
names(sales1) <- c("cid","cname","trainer","fee","duration")

sales1$cid
sales1$cname
sales1$trainer
sales1$fee
sales1$duration

sales1$trainer


# Add a new element at the end of the list by using position
sales1[6] <- "Hyderabad"

sales1[6]

print(sales1)
# Delete the last element of the list by using position
sales1[6] <- NULL

sales1[6]

print(sales1)
# Update the 2nd element of the list by using position
sales1[2] <- "DataAnalysis"

sales1[2]

print(sales1)


# Add a new element at the end of the list by using name
sales1$Address <- "Hyderabad"

sales1$Address

print(sales1)
# Delete the last element of the list by using name
sales1$Address <- NULL

sales1$Address

print(sales1)
# Update the 2nd element of the list by using name
sales1$cname <- "MachineLearning"

sales1$cname

print(sales1)


# Merging Lists:
# ==============

# --> We can merge many lists into one list by using list() function.

# First create the two lists

a <- list(10,20,30,40)

b <- list("A","B","C","D")

# Merge the a and b lists

c <- c(a,b)

print(c)

typeof(a)

d <- c(a[1],b[2])

print(d)

e <- c(a[c(1,4)],b[c(1,4)])

print(e)

f <- c(a[1:3],b[2:4])

print(f)

g <- c(a[-4],b[-1])

print(g)


# Converting List to Vector:
# ==========================

# --> for doing future manipulation it is better to convert the list into a vector.

# --> Arithmetic operations can be applied on the vectors.

# --> to convert the list into vector we have to use unlist() function.

# --> unlist() takes the inputs as list and produces a vector.

a <- list(seq(10,50,10))
b <- list(seq(60,100,10))
print(a)
print(b)

typeof(a)
typeof(b)

# Convert the lists to vectors

c <- unlist(a)
d <- unlist(b)
print(c)
print(d)
typeof(c)
typeof(d)

# Now apply arithmetic operations

e <- c+d
print(e)
f <- c*d
print(f)
typeof(e)
typeof(f)

# Once observe this manipulation in vector, what will happen

a <- c(10,20,30)
names(a) <- c("A","B","C")

a
a["D"] <- 40
print(a)
typeof(a)
a$E <- 50
print(a)
typeof(a)
a <- unlist(a)
print(a)
typeof(a)


# Return a list

a <- list(x=1,y=2)
a[1]
a["x"]
# Return only element in list

a[[1]]
a[["a"]]


# ---
# Data Frame:
# ---

# creating a students data frame

students <- data.frame(
  sid=c(1:5),
  sname=c("Srinu","Vasu","Nivas","Reddy","Sai"),
  course=c("R","Python","Weka","DS","ML"),
  fee=c(10000,8000,5000,2000,5000))

View(students)

students
class(students)
typeof(students)
dim(students)
print(students)
rownames(students) <- students$sid
students$sid <- NULL
print(students)
is.matrix(students)
is.data.frame(students)
# to get the structure of the data frame

str(students)

# to get the summary(Statistical Summmary) of data in data frame

summary(students)


# Convert the columns of a data.frame to characters:
# --------------------------------------------------

# --> By default, data frames convert characters to factors.

# --> The default behavior can be changed with the stringsAsFactors parameter.

# --> Here stringsAsFactors can be set to FALSE.

# --> If the data has already been created, factor columns can be converted to character columns as shown below.
# Convert all columns to character

students[] <- lapply(students, as.character)
str(students)
# Create a students data frame without stringsAsFactors

students <- data.frame(
  sid=c(1:5),
  sname=c("Srinu","Vasu","Nivas","Reddy","Sai"),
  course=c("R","Python","Weka","DS","ML"),
  fee=c(10000,8000,5000,2000,5000),
  stringsAsFactors=FALSE)
students
print(students)
typeof(students)
class(students)
cat("Dimension of Stud_df = ", dim(students))

cat("Dimension of Stud_df = ", dim(students))
cat("\nTotal number of rows = ", nrow(students))
cat("\nTotal number of cols = ", ncol(students))
cat("\nRownames are = ", rownames(students))
cat("\nColnames are = ", colnames(students))
names(students)
str(students)
summary(students)
rownames(students) <- students$sname
students$sname <- NULL
students

# creating a emp data frame

emp <- data.frame(
  eid=c(101:105),
  ename=c("Srinu","Vasu","Nivas","Reddy","Sai"),
  salary=c(95000,85000,75000,50000,65000),
  desig=c("DataScientist","MLDeveloper","DataAnalyst","Testing","DBA"),
  address=c("Hyd","Chennai","Bang","Hyd","Bang"),
  stringsAsFactors=FALSE)
print(emp)
cat("Dimension  = ", dim(emp))
cat("\nTotal number of rows = ", nrow(emp))
cat("\nTotal number of cols = ", ncol(emp))
cat("\nRownames are = ", rownames(emp))
cat("\nColnames are = ", colnames(emp))
names(emp)
str(emp)
summary(emp)

# creating a course data frame

cid=c(10,20,30)
cname=c("DataScience","DataAnalytics","MachineLearning")
cfee=c(10000,8000,10000)
course <- data.frame(cid,cname,cfee)
course <- data.frame(cid,cname,cfee,stringsAsFactors=F)
print(course)



# Extract Data from Data Frame:
# ============================

# --> Syntax for accessing rows and columns: [, [[, and $

# --> Like a matrix with single brackets data[rows, columns]
# Using row and column numbers
# Using column and row names

# --> Like a list:
# With single brackets data[columns] to get a data frame
# With double brackets data[[one_column]] to get a vector
# With $ for a single column data$column_name

# --> Here we can extract the specific column from a data frame using column name.

# Extract Specific columns on emp data frame.

emp1 <- data.frame(emp$ename,emp$salary)
print(emp1)
# Extract first three rows.

print(emp[(1:3),])
# Extract 2nd and 4th row with 1st and 4th column.

print(emp[c(2,4), c(1,4)])
print(emp)
cat("\n", emp[1,2])
cat("\n",emp[,2])
cat("\n",emp[1:2,2])
emp[1:2,2:4]
emp$ename
emp[,"ename"]
data.frame(emp$ename)
data.frame(emp[,c("ename","salary")])
data.frame(emp[,2:3])
data.frame(emp[c(1,3), c("ename","salary")])
emp$ename[2]
c(emp$ename,emp$salary)
list(emp$ename,emp$salary)
data.frame(emp$ename,emp$salary)


data.frame(emp[,c("ename","salary")])
data.frame(emp[,2:3])
data.frame(emp[c(1,3), c("ename","salary")])


# Expand Data Frame:
# ==================

# --> Data frame can be expanded by adding columns and rows.

# Add Column:
# -----------

# --> Add the column using a new column name.
# Add the "contact" coulmn.

emp$contact <- c(9292005440,9898989898,9696969696,9595959595,9191919191)

print(emp)
View(emp)


# column bind and row bind:
# =========================

# --> Combine R Objects by Rows or Columns.

# --> Take a sequence of vector, matrix or data-frame arguments and combine by columns or rows.

# --> c to combine vectors as vectors.

# --> data.frame to combine vectors and matrices as a data frame.

# --> The functions to bind rows and columns are cbind() and rbind() respectively.
# cbind()

# Syntax of cbind() in R

# cbind(..., deparse.level = 1)

# Arguments:

# ...            : Vectors, matrices, or data frames to be combined by columns.

# deparse.level  : Controls how column names are created (default is 1).



# Example usage:
a <- 1:5
b <- 6:10
c <- cbind(a, b)  # Combines 'a' and 'b' as columns in a matrix

# You can also combine more than two objects:
d <- 11:15
result <- cbind(a, b, d)

# cbind() can combine vectors, matrices, or data frames as columns.
c <- cbind(1:5, 1:5)
print(c)
c <- cbind(1:5, 6:10)
print(c)
c <- cbind(1, 1:5)	# Here 1 is recycled
print(c)
c <- cbind(c, 6:10)	# insert a column at last
print(c)

c <- cbind(c)[,c(2,1,3)]	# insert a column at required position
print(c)
c <- cbind(c,11:15)[,c(1,3,4,2)]	# insert a column at required position
print(c)


# rbind()

# rbind()

# Syntax of rbind() in R

# rbind(..., deparse.level = 1)

# Arguments:
# ...            : Vectors, matrices, or data frames to be combined by rows.
# deparse.level  : Controls how row names are created (default is 1).


a <- (1:5)
a
b<-(6:10)
b
# Example usage:
a <- 1:5
b <- 6:10
c <- rbind(a, b)  # Combines 'a' and 'b' as rows in a matrix

print(c)

# You can also combine more than two objects:
d <- 11:15
result <- rbind(a, b, d)

cat("result =", result, "\n")

# rbind() can combine vectors, matrices, or data frames as rows.
r <- rbind(1:5,1:5)
print(r)
r <- rbind(1,1:5)	# Here 1 is recycled
print(r)
r <- rbind(a = 1, b = 1:5)
print(r)


# Add Row:
# -------

# --> Adding a Single Observation (row)

print(emp)
emp <- rbind(emp,c(106,"Data",45000,"Java","Hyd",9589695895))
print(emp)

#--> Adding a Many Observations (rows)

emp <- rbind(emp,c(107,"Data",45000,"Java","Hyd",9589695895),
             c(108,"Hills",40000,"Testing","Chennai",9589658965))
print(emp)



# --> Adding more rows to an existing data frame, we need to bring in the new rows in the same structure as the existing data frame and use the rbind() function.

# --> Here we create a data frame with new rows and merge it with the existing data frame to create the final data frame.

# Create the second data frame

emp_2 <- data.frame(
  eid=c(109,110),
  ename=c("Nandu","Naga"),
  salary=c(95000,85000),
  desig=c("DataScientist","MLDeveloper"),
  address=c("Hyd","Chennai"),
  contact=c(9494949494,9393939393),
  stringsAsFactors=FALSE)

print(emp_2)

# we can merge two data frames using rbind() function
# Bind the two data frames.

emp_final <- rbind(emp,emp_2)
print(emp_final)
View(emp_final)

# --> We can join multiple vectors by using the cbind() function.

cid = c(10, 20, 30)
cname = c("DataScience", "DataAnalytics", "MachineLearning")
cfee = c(10000, 8000, 10000)

# Combine above three vectors.

course <- cbind(cid, cname, cfee)
print(course)
str(course)
typeof(course)
class(course)
course <- data.frame(cid, cname, cfee)
print(course)
typeof(course)
class(course)
str(course)
course <- data.frame(cid, cname, cfee, stringsAsFactors = FALSE)
print(course)
str(course)
typeof(course)
class(course)

# Create another data frame with similar columns

course_new <- data.frame(
  cid = c(40, 50, 60),
  cname = c("DataScience", "DataAnalytics", "MachineLearning"),
  cfee = c(10000, 8000, 10000),
  stringsAsFactors = F)
print(course_new)
str(course_new)
typeof(course_new)
class(course_new)

# Combine rows from both the data frames.

course_final <- rbind(course, course_new)
print(course_final)
str(course_final)
typeof(course_final)
class(course_final)


