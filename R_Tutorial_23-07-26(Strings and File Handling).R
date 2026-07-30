############################################################
# STRINGS IN R
############################################################

# --> A string can be created using single or double quotes.
# --> Internally, R stores all strings using double quotes.
# --> The class of character data type is "character".
# --> print() and cat() are the most basic functions to display text.

print("Hello World")   # "Hello World"
cat("Hello World\n")   # Hello World (newline)
cat("Hello","World")     # Hello World> (no newline)

paste0("Hello", "World!")

# --> cat() takes one or more character vectors.
# --> If length > 1, elements are separated by space.
cat(c("hello", "world", "\n"))  # hello world


############################################################
# VALID AND INVALID STRINGS
############################################################

chr <- 'this is a string'
chr <- "this is a string"

# Valid uses of quotes inside strings
chr <- "this 'is' valid"
chr <- 'this "is" valid'

# Invalid because quotes break the string (Do NOT run)
# chr <- "this is "not" valid"
# chr <- 'this is 'not' valid'

# --> Empty character structures
empty_str <- ""             # empty string, length = 1
empty_chr <- character(0)   # empty vector of mode character, length = 0

class(empty_str)   # character
class(empty_chr)   # character
length(empty_str)  # 1
length(empty_chr)  # 0

# --> character(n) creates vector of empty strings
# --> We can assign values outside current length → R auto-fills NA
chr_vector <- character(2)
chr_vector                # ""  ""
chr_vector[3] <- "Three"
chr_vector                # "" "" "Three"
chr_vector[5] <- "Five"
chr_vector                # "" "" "Three" NA "Five"
chr_vector[2] <- "Two"
chr_vector
length(chr_vector)        # 5
class(chr_vector)         # character


############################################################
# STRING MANIPULATION FUNCTIONS IN BASE R
############################################################
# Includes:
# paste(), format(), toupper(), tolower(), substring(), nchar()


############################################################
# paste()
############################################################
# --> Used for combining or merging strings
# Syntax:
# paste(..., sep = " ", collapse = NULL)

a <- "Heartly"
b <- "Welcome to"
c <- "the MTech CB Course of IIITD"

paste(a, b, c)                          # space default
paste(a, b, c, sep = "$")               # custom separator
paste(a,b,c, sep = " ") # equivalent to paste(a, b, c)
paste(a, b, c, sep = "", collapse = "") # no separator # similar to paste0(a,b,c)
paste(a, b, c, sep = " ", collapse = " ")
paste(a, b, c, sep = "-", collapse = " ")
paste(a, b, c, sep = "_", collapse = "_")
paste(a, b, c, sep = " ", collapse = "_")

# sep: Joins the corresponding elements of different vectors.
# collapse: Joins all the resulting strings into one single string.

# Distinguishing Sep & Collapse with example

d <- c("Data", "Science", "IIIT")
f <- c("Delhi", "Bangalore", "Hyderabad")

print(paste(d))

print(length(paste(d)))

print(length(paste(d, collapse = "")))

print(paste(d, collapse = ""))

print(paste(d, f, sep = "$")) # Each indices are being separated by "$"

print(paste(d, f, sep = "$", collapse = ""))

############################################################
# Difference: paste() vs paste0()
############################################################
# paste()  → default separator is a space (" ")
# paste0() → default separator is nothing ("")
paste(a, b, c)       # "Heartly Welcome to DataHills!"
paste0(a, b, c)      # "HeartlyWelcometoDataHills!"

# Another example between paste and paste0

# First, create the variables (you already did this)
s1 <- "All"
s2 <- "Fungal_Species"
s3 <- "Profiles"

# 1. Run the assignment command to CREATE the variable
default_paste <- paste(s1, s2, s3)

# 2. NOW you can print the variable
print(default_paste)

print(paste0(s1, s2, s3))

# The Difference Between paste() and paste0()

# The distinction you're looking for, which was the "homework", is all about the default separator:

# paste()  By default, it joins strings using a single space (" ") as the separator.

# paste0() This is a "shortcut" version that joins strings using no separator ("").

# Here are the exact commands that show the difference:


# Using paste0()
paste0(s1, s2, s3)



## strsplit usage

concat_string = paste0(c(11:20),collapse=":")

print(concat_string)

separted_string <- strsplit(concat_string,split=":") # split = ":" is telling us from where we need to split the string

print(separted_string)

print(unlist(separted_string))


############################################################
# toupper()
############################################################
# --> Converts lowercase to uppercase
toupper("Welcome to DataHills")   # "WELCOME TO DATAHILLS"


############################################################
# tolower()
############################################################
# --> Converts uppercase to lowercase
tolower("Welcome to DataHills")   # "welcome to datahills"


############################################################
# substring()
############################################################
# --> Extract substring portion
# Syntax: substring(x, first, last)
substring("DataHills", 5, 7)      # "Hills"


############################################################
# nchar()
############################################################
# --> Count characters including spaces
nchar("Welcome to IIITD")     # 16
nchar(9292005440)                 # 10 (converted to string)




##########################
# File Handling in R
##########################

# We'll create a sample data frame to use for writing and reading
pt_data <- data.frame(
  subject_name = c("John Doe", "Jane Doe", "Steve Graves"),
  temperature = c(98.1, 98.6, 101.4),
  flu_status = c(FALSE, FALSE, TRUE),
  gender = c("MALE", "FEMALE", "MALE"),
  stringsAsFactors = FALSE
)

print("--- Original Data Frame ---")
print(pt_data)


## write.table()

# We will write our 'pt_data' data frame to a file named "patient_output.txt"

write.table(
  pt_data,                      # The data frame to write
  file = "patient_output.txt",  # The name of the output file
  sep = "\t",                   # Use a tab character as the separator
  row.names = FALSE,            # Don't include R's internal row numbers (1, 2, 3)
  quote = FALSE                 # Don't put quotation marks around the text
)

print("File 'patient_output.txt' has been created.")


## read.table()

# Now we read the file 'patient_output.txt' back into R

read_data <- read.table(
  "patient_output.txt",         # The path to the file we want to read
  sep = "\t",                   # Specify that the file uses tabs as separators
  header = TRUE                 # Tell R that the first row is the header (column names) [cite: 419]
)

print("--- Data Read Back with read.table() ---")
print(read_data)
View(read_data)

# You can use 'str()' to check that the data types were read correctly
str(read_data)


## read.table() with row.names

# --- First, let's create a file where the subject name is the first column ---
# We'll use our original 'pt_data'
write.table(
  pt_data,
  file = "patient_output_with_rownames.txt",
  sep = "\t",
  row.names = FALSE,
  quote = FALSE
)


# Now, read it using the 'row.names = 1' argument
# This tells read.table to use the 1st column as the row names [cite: 419]
read_data_with_rows <- read.table(
  "patient_output_with_rownames.txt",
  sep = "\t",
  header = TRUE,
  row.names = 1   # Use the first column as row names
)

print("--- Data Read with First Column as Row Names ---")
print(read_data_with_rows)
View(read_data_with_rows)

# Note that 'subject_name' is no longer a column, but the index for the rows
print(rownames(read_data_with_rows))



# read.csv() and write.csv()

# First, let's use the same sample data frame
pt_data <- data.frame(
  subject_name = c("John Doe", "Jane Doe", "Steve Graves"),
  temperature = c(98.1, 98.6, 101.4),
  flu_status = c(FALSE, FALSE, TRUE),
  gender = c("MALE", "FEMALE", "MALE"),
  stringsAsFactors = FALSE
)

# ----------------------------------------------------
# 1. write.csv(): Writing to a .csv file
# ----------------------------------------------------
# This function automatically uses a comma (,) as the separator.
# Using row.names = FALSE is good practice unless your row names are important data[cite: 426].
write.csv(
  pt_data,
  file = "patient_output.csv",
  row.names = FALSE,  # Don't save the R internal row numbers (1, 2, 3)
  quote = TRUE        # Puts quotes around strings, which is standard for CSVs [cite: 426, 427]
)

print("File 'patient_output.csv' has been created.")

# ----------------------------------------------------
# 2. read.csv(): Reading from a .csv file
# ----------------------------------------------------
# This function assumes header = TRUE and sep = "," by default.
csv_data <- read.csv(
  "patient_output.csv",
  header = TRUE  # This is the default, but good to be explicit
)

print("--- Data Read Back with read.csv() ---")
print(csv_data)
View(csv_data)

# Check the data structure
str(csv_data)


## read.xlsx() and write.xlsx()

## read.xlsx() and write.xlsx() using modern packages (No Java required)

# ----------------------------------------------------
# 0. Create Sample Data
# ----------------------------------------------------
# We'll create a sample data frame to use for writing and reading
pt_data <- data.frame(
  subject_name = c("John Doe", "Jane Doe", "Steve Graves"),
  temperature = c(98.1, 98.6, 101.4),
  flu_status = c(FALSE, FALSE, TRUE),
  gender = c("MALE", "FEMALE", "MALE"),
  stringsAsFactors = FALSE
)

# ----------------------------------------------------
# 1. Install and Load the Packages
# ----------------------------------------------------
# You only need to run install.packages() once
# install.packages("openxlsx")  # For writing .xlsx files
# install.packages("readxl")    # For reading .xlsx files

# You must load the libraries for each session
library(openxlsx)
library(readxl)
print("Packages 'openxlsx' and 'readxl' loaded.")

# ----------------------------------------------------
# 2. write.xlsx(): Writing to an .xlsx file
# ----------------------------------------------------
# We use the write.xlsx() function from the 'openxlsx' package
write.xlsx(
  pt_data,
  file = "patient_output.xlsx",
  sheetName = "PatientData",  # Name the sheet inside the Excel file
  rowNames = FALSE,           # Don't include R's row numbers
  colNames = TRUE             # Include the column headers
)

print("File 'patient_output.xlsx' has been created.")

# ----------------------------------------------------
# 3. read_excel(): Reading from an .xlsx file
# ----------------------------------------------------
# We use the read_excel() function from the 'readxl' package
# It's simpler: you just specify the file and the sheet (by number or name)
xlsx_data <- read_excel(
  "patient_output.xlsx",
  sheet = 1  # Read the first sheet in the workbook
  # You could also use: sheet = "PatientData"
)

print("--- Data Read Back with read_excel() ---")
# read_excel returns a "tibble", which is a modern data frame
print(xlsx_data)
View(xlsx_data)

# Check the data structure
str(xlsx_data)

# ----------------------------------------------------
# 4. Getting Help
# ----------------------------------------------------
# To learn more about the new functions, you can use:
# help(write.xlsx)
# help(read_excel)

# -----------------------------
# Creating a sample data frame
# -----------------------------
df_tsv <- data.frame(
  Name = c("Alice", "Bob", "Charlie"),
  Age  = c(25, 30, 28),
  Score = c(89, 92, 85)
)

# -----------------------------
# Writing the data frame as TSV
# -----------------------------
write.table(df_tsv,
            file = "sample_data.tsv",
            sep = "\t",
            row.names = FALSE,
            quote = FALSE)

cat("TSV file created: sample_data.tsv\n")


# -----------------------------
# Reading a TSV file
# -----------------------------
tsv_data <- read.table("sample_data.tsv",
                       sep = "\t",
                       header = TRUE,
                       stringsAsFactors = FALSE)

tsv_data
View(tsv_data)

# Optional tidyverse method
library(readr)
write_tsv(df_tsv, "sample_data_fast.tsv")

## 2. Working with JSON Files

# install.packages("jsonlite")     # Run once
library(jsonlite)

# -----------------------------
# Creating a list (JSON-style)
# -----------------------------
data_json <- list(
  students = list(
    list(name = "Alice", age = 25, score = 89),
    list(name = "Bob", age = 30, score = 92),
    list(name = "Charlie", age = 28, score = 85)
  )
)

# -----------------------------
# Writing JSON file
# -----------------------------
write_json(data_json, "students.json", pretty = TRUE)

cat("JSON file created: students.json\n")


# -----------------------------
# Reading a JSON file
# -----------------------------
json_data <- fromJSON("students.json")

json_data


df_to_json <- toJSON(df_tsv, pretty = TRUE)
write(df_to_json, file = "df_students.json")


json_df <- fromJSON("df_students.json")
json_df



