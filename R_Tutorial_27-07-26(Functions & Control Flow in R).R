############################################################
# FUNCTIONS IN R
############################################################

# --> A function is a self-contained block of instructions
#     created for performing a specific task.
# --> Helps avoid code repetition and reduces complexity.
# --> Created using the keyword function().
# --> Two types:
#     (1) Built-in (predefined)
#     (2) User-defined


############################################################
# BUILT-IN FUNCTIONS
############################################################

# Examples:
search()         # lists attached packages
seq(1,10,2)      # sequence
rep("DataHills",7)
c(10,20,30,40,50)
sum(1:10)

# --> We can view source of base R functions by typing name only
search
seq
rep
c
sum


############################################################
# USER-DEFINED FUNCTIONS
############################################################

# Syntax:
# function_name <- function(arg1, arg2, ...){
#     statements # Function_Body
#     return(value)
# }

# Components: Function name, Arguments, Function body, Return value


# 1️⃣ Function without arguments
addnum <- function(){
  a = 10
  b = 20
  result <- a + b
  return(result)
}
addnum() # Function Calling


# 2️⃣ Function with one argument
pownum <- function(a){
  result <- a^2
  return(result)
}
pownum(10) # User defined input

# Vector input also works
x <- c(10,20,30,40,50)
pownum(x)


# 3️⃣ Function with multiple arguments
addnum <- function(a,b){
  result <- a+b
  return(result)
}

# By position
addnum(10,20)
addnum(100,200)

# By name
addnum(a=20,b=30)
addnum(b=30,a=20)


# 4️⃣ Function with default arguments
subnum <- function(a=10,b=20){
  result <- a-b
  return(result)
}

subnum()         # default values used
subnum(30,10)
subnum(b=10,a=30)


############################################################
# CONTROL FLOW STATEMENTS
############################################################
# --> Control execution using conditions and loops
# Types:
# 1. Decision making: if, if-else, if-elseif, switch
# 2. Looping: repeat, while, for
# 3. Loop control: break, next


############################################################
# DECISION MAKING
############################################################

if(2 > 5)
  print("Welcome")
print("DataHills")

if (5 != 5 & 5 > 8) {
  print("Welcome to")
  print("DataHills")
} else {
  print("Welcome to")
  print("Data Science")
}


############################################################
# LOOPS
############################################################
# repeat, while, for
# Loop control: break, next


### 1️⃣ repeat Loop
x <- 1
repeat {
  print(x)
  x <- x + 1
  if(x > 5){
    break
  }
}


### 2️⃣ while Loop
x <- 1
while(x <= 5){
  print(x)
  x <- x + 1
}


### 3️⃣ for Loop
for(i in 1:5){
  b <- i^2
  print(b)
}


############################################################
# LOOP CONTROL STATEMENTS
############################################################

# break → terminate loop
for(i in 1:10){
  if(i == 5){
    break
  }
  print(i)
}

# next → skip current iteration
for(i in 1:10){
  if(i %% 2 == 0){
    next
  }
  print(i)
}


############################################################
# FUNCTION USING LOOP
############################################################

powseq <- function(a){
  for(i in 1:a){
    b <- i^2
    print(b)
  }
}
powseq(5)

# Find the computation cost of this function. (H.W.)

############################################################
# FACTORS — INTERNAL STORAGE
############################################################

btypes <- factor(c('A','O','AB','A','O'))
levels(btypes) <- c('A','B','AB','O')
print(btypes)
str(btypes)
as.numeric(btypes)  # numeric codes

# typeof for object and elements
typeof(a)
lapply(a, typeof)
sapply(a, typeof)


############################################################
# APPLY FAMILY
############################################################
# lapply(X, FUN) → list output
# sapply(X, FUN) → simplified vector/matrix output

a <- c(10,20,30,40)
typeof(a)
lapply(a, typeof)  # returns list
sapply(a, typeof)  # returns vector


############################################################
# tapply()
############################################################
# --> Apply function to subsets based on factor
# Syntax: tapply(X, INDEX, FUN)

values <- c(10, 20, 30, 40, 50, 60)
groups <- c("A", "A", "B", "B", "C", "C")

tapply(values, groups, mean)
tapply(values, groups, sum)
tapply(values, groups, max)
tapply(values, groups, min)
tapply(values, groups, length)  # count per group


############################################################
# SET OPERATIONS
############################################################
# intersect , setdiff , union , unique

a <- c(1, 2, 3, 4)
b <- c(3, 4, 5, 6)

intersect(a, b)
setdiff(a, b)
setdiff(b, a)
union(a, b)
unique(c(a, b))
