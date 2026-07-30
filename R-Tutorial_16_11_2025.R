if(FALSE) {
  "We put such comments inside, either
 single or double quote" }


a <- 10
print(a)

a <- "PGD Course IIITD"
cat("Welcome to ", a)


typeof(a)

typeof(10)

class(a)
class(10)


mode(a)
mode(10)

ls()

# Display the variables starting with the pattern "a"
ls(pattern="a")

ls(all.names=TRUE)


rm(a)

rm(list = ls())

ls()


a <- c(10,20,30,40)

print(a)


typeof(a)


a <- 10 # double
b <- 20L # integer
c <- "DataHills" # character
d <- TRUE # logical 
e <- 2+3i  # complex


a <- c(10,20,30,40,50)
b <- c(20L,40L,60L,80L)
c <- c("Srinivas","DataHills","DataScience","MachineLearning")
d <- c(T,FALSE,TRUE,F,T,F)
e <- c(2+3i,4+4i,5+6i)


