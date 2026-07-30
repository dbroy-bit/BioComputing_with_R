# ---
# Data Frame:
# ---

# Formal Definition of Data Frames in R
# ===========
# --> Two dimensional object with heterogeneous data types.
# --> Data frame is a table.
# --> Data frames are commonly used for data analysis.
# --> Column names should not be empty.
# --> Row names should be unique.
# --> To create a data frame: data.frame()

students <- data.frame(
  sid = 1:5,
  sname = c("Srinu","Vasu","Nivas","Reddy","Sai"),
  course = c("R","Python","Weka","DS","ML"),
  fee = c(10000,8000,5000,2000,5000),
  stringsAsFactors = FALSE
)


cat("Students Data Frame:\n")
print(students)
str(students)
summary(students)

# Convert sname as rownames
rownames(students) <- students$sname
students$sname <- NULL  # Remove sname column after using it as rownames
cat("\nStudents After Setting Row Names:\n")
print(students)


# ---------------------------------------------
# Employee Data Frame
# ---------------------------------------------
emp <- data.frame(
  eid = 101:105,
  ename = c("Srinu","Vasu","Nivas","Reddy","Sai"),
  salary = c(95000,85000,75000,50000,65000),
  desig = c("DataScientist","MLDeveloper","DataAnalyst","Testing","DBA"),
  address = c("Hyd","Chennai","Bang","Hyd","Bang"),
  stringsAsFactors = FALSE
)
cat("\nEmployee Data Frame:\n")
print(emp)
str(emp)

# Extract data
emp1 <- data.frame(Name = emp$ename, Salary = emp$salary)
cat("\nExtracting Columns:\n")
print(emp1)

cat("\nRows 1 to 3:\n")
print(emp[1:3,])

cat("\nSpecific rows & cols [2,4] rows & [1,4] columns:\n")
print(emp[c(2,4), c(1,4)])

# ---------------------------------------------
# Add Column
# ---------------------------------------------
emp$contact <- c(9292005440,9898989898,9696969696,9595959595,9191919191)
cat("\nEmployee After Adding Contact:\n")
print(emp)


# ---------------------------------------------
# Row bind (Add New Rows)
# ---------------------------------------------
emp <- rbind(emp,
             data.frame(eid=106, ename="Data", salary=45000,
                        desig="Java", address="Hyd", contact = 9589695895),
             data.frame(eid=107, ename="Data", salary=45000,
                        desig="Java", address="Hyd", contact = 9589695895),
             data.frame(eid=108, ename="Hills", salary=40000,
                        desig="Testing", address="Chennai", contact = 9589658965)
)

cat("\nEmployee After Adding More Rows:\n")
print(emp)

# Another DF to append
emp_2 <- data.frame(
  eid=c(109,110),
  ename=c("Nandu","Naga"),
  salary=c(95000,85000),
  desig=c("DataScientist","MLDeveloper"),
  address=c("Hyd","Chennai"),
  contact=c(9494949494,9393939393),
  stringsAsFactors=FALSE
)

emp_final <- rbind(emp, emp_2)
cat("\nFinal Employee Data:\n")
print(emp_final)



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

print(c)

# You can also combine more than two objects:
d <- 11:15
result <- cbind(a, b, d)
print(result)


# cbind() can combine vectors, matrices, or data frames as columns.
c <- cbind(1:5, 1:5)
print(c)
c <- cbind(1:5, 6:10)
print(c)
c <- cbind(2, 1:5)	# Here 1 is recycled
print(c)
c <- cbind(c, 6:10)	# insert a column at last
print(c)

c <- cbind(c)[,c(2,1,3)]	# insert a column at required position
print(c)
c <- cbind(c,11:15)[,c(1,3,4,2)]	# insert a column at required position
print(c)


# ---------------------------------------------
# Course Data Frame
# ---------------------------------------------
course <- data.frame(
  cid=c(10,20,30),
  cname=c("DataScience","DataAnalytics","MachineLearning"),
  cfee=c(10000,8000,10000),
  stringsAsFactors = FALSE
)
cat("\nCourse Data Frame:\n")
print(course)


# Add More Rows
course_new <- data.frame(
  cid = c(40, 50, 60),
  cname = c("DataScience", "DataAnalytics", "MachineLearning"),
  cfee = c(10000, 8000, 10000),
  stringsAsFactors = FALSE
)

course_final <- rbind(course, course_new)
cat("\nFinal Course Data:\n")
print(course_final)


#######################################################
# MERGING DATA FRAMES (JOIN OPERATIONS LIKE SQL)
#######################################################

student_details <- data.frame(
  s_name = c("Sreenu","Vasu","Nivas","Reddy","Sai"),
  address = c("Hyd","Bang","Chennai","Pune","Mumbai"),
  contact = c(9292005440,9898989898,9696969696,9595959595,9292929292),
  stringsAsFactors = FALSE
)

course_details <- data.frame(
  s_name = c("Sreenu","Vasu","Nivas","Reddy","Sai"),
  course = c("DataScience","MachineLearning","DataAnalytics","R","Python"),
  fee = c(20000,15000,10000,8000,10000),
  stringsAsFactors = FALSE
)

cat("\nStudent Details:\n")
print(student_details)
cat("\nCourse Details:\n")
print(course_details)


# ---------------------------------------------
#  INNER JOIN (only matching rows)
# ---------------------------------------------
inner_join <- merge(student_details, course_details, by="s_name", all=FALSE)
cat("\nInner Join Result:\n")
print(inner_join)


# ---------------------------------------------
# Modify student_details for showcasing outer joins
# ---------------------------------------------
student_details$s_name[c(3,5)] <- c("Rama","Sita")  # Non-matching names

cat("\nModified Student Details:\n")
print(student_details)


# ---------------------------------------------
#  FULL OUTER JOIN (matching + non-matching)
# ---------------------------------------------
full_outer <- merge(student_details, course_details,
                    by.x="s_name", by.y="s_name", all=TRUE, sort=FALSE)

cat("\nFull Outer Join Result:\n")
print(full_outer)


# ---------------------------------------------
#  LEFT OUTER JOIN
# ---------------------------------------------
left_join <- merge(student_details, course_details,
                   by="s_name", all.x=TRUE, sort=FALSE)

cat("\nLeft Outer Join:\n")
print(left_join)


# ---------------------------------------------
#  RIGHT OUTER JOIN
# ---------------------------------------------
right_join <- merge(student_details, course_details,
                    by="s_name", all.y=TRUE, sort=FALSE)

cat("\nRight Outer Join:\n")
print(right_join)


# ---------------------------------------------
# CROSS JOIN (No condition → m×n rows)
# ---------------------------------------------
cross_join <- merge(student_details, course_details, by=NULL)
cat("\nCross Join (Cartesian Product):\n")
print(cross_join)

