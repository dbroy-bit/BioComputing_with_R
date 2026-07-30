############################################################
# DATA EXPLORATION & UNDERSTANDING — R TUTORIAL SCRIPT
# Covers: Data Types, Structures, Summaries, Missing Data,
#         Imputation, Central Tendency, Distributions,
#         Apply Family, Quantiles, Grouped Measures, etc.
############################################################


############################################################
# INTRODUCTION
############################################################
# Data exploration is the FIRST step before modeling.
# This script demonstrates:
#  - Loading data
#  - Inspecting features
#  - Handling missing values
#  - Central tendency & dispersion
#  - Data structures (vector, list, matrix, dataframe)
#  - Apply family
############################################################


############################################################
# DATA EXPLORATION & UNDERSTANDING — SECTIONS 1 TO 6
# Using sample_data.csv / sample_data.xlsx
############################################################


############################################################
# 1. LOADING THE SAMPLE DATA
############################################################

# Install if needed:
# install.packages("readxl")

library(readxl)

# Load CSV file
data_csv <- read.csv("sample_data.csv")

# Load Excel file
data_xlsx <- read_excel("sample_data.xlsx")

# View first few rows
head(data_csv)

# Structure of dataset
str(data_csv)



############################################################
# 2. CHECKING BASIC STRUCTURE & FEATURE INFORMATION
############################################################

# Dimensions: rows x columns
dim(data_csv)

# Column names (features)
names(data_csv)

# Row names
rownames(data_csv)

# Dimnames (both row & column names)
dimnames(data_csv)

# Summary of features (numeric → min, max, mean; categorical → freq)
summary(data_csv)



############################################################
# 3. IDENTIFYING MISSING VALUES
############################################################

# Check missing values (TRUE = NA)
is.na(data_csv)

# Count missing values per column
colSums(is.na(data_csv))

# Total missing values in dataset
sum(is.na(data_csv))

# Visual: which rows contain NA?
which(!complete.cases(data_csv))



############################################################
# 4. REMOVING MISSING VALUES
############################################################

# Remove all rows containing ANY NA
data_no_na <- na.omit(data_csv)

# View cleaned dataset
data_no_na

# Compare dimensions before & after removal
dim(data_csv)
dim(data_no_na)



############################################################
# 5. SIMPLE IMPUTATION — REPLACE NA WITH MEAN
############################################################

# Make a copy for mean imputation
data_mean_imp <- data_csv

# 5A. Replace NA in Age with mean(Age)
mean_age <- mean(data_mean_imp$Age, na.rm = TRUE)
data_mean_imp$Age <- ifelse(is.na(data_mean_imp$Age),
                            mean_age,
                            data_mean_imp$Age)

# 5B. Replace NA in Height with mean(Height)
mean_height <- mean(data_mean_imp$Height, na.rm = TRUE)
data_mean_imp$Height <- ifelse(is.na(data_mean_imp$Height),
                               mean_height,
                               data_mean_imp$Height)

# View imputed dataset
data_mean_imp



############################################################
# 6. ADVANCED IMPUTATION — KNN & RANDOM FOREST
############################################################


############################################################
# KNN IMPUTATION — SHORT NOTES
############################################################
# KNN (K-Nearest Neighbors) Imputation fills missing values
# by finding the 'k' most similar rows (neighbors) in the
# dataset and using their values to estimate the missing one.
#
# How it works:
# 1. Identify rows with missing values.
# 2. Compute distance to other complete rows (Euclidean).
# 3. Select the closest 'k' rows.
# 4. For numeric variables → use mean of neighbors.
#    For categorical variables → use majority vote.
#
# Advantages:
# - Simple and often highly accurate.
# - Preserves local structure of data.
#
# Disadvantages:
# - Slow on very large datasets.
# - Sensitive to scaling of variables.
#
# In R, VIM::kNN performs this automatically.
############################################################

# ---- KNN IMPUTATION ----
library(VIM)
data_knn_imp <- kNN(data_csv)
head(data_knn_imp)


############################################################
# RANDOM FOREST IMPUTATION — SHORT NOTES
############################################################
# Random Forest Imputation (missForest) uses an ensemble of
# decision trees to predict missing values based on all other
# variables in the dataset.
#
# How it works:
# 1. For each variable with missing values:
#      - Build a random forest model using the other variables.
#      - Predict the missing entries.
# 2. Repeat iteratively until predictions stabilize.
#
# Advantages:
# - Handles nonlinear relationships extremely well.
# - Works with both numeric and factor variables.
# - High accuracy even with complex datasets.
#
# Disadvantages:
# - Requires more computation than simple methods.
# - Needs factors instead of character columns.
#
# In R, missForest() performs iterative RF-based imputation.
############################################################



# ---- RANDOM FOREST IMPUTATION (Requires factor/numeric) ----
library(missForest)

# Convert character columns to factor
data_rf <- data_csv
data_rf$City <- as.factor(data_rf$City)

# Run missForest
data_rf_imp <- missForest(data_rf)

# View imputed output
data_rf_imp$ximp

############################################################
# END OF SECTIONS 1–6
############################################################




############################################################
# 7. DATA TYPES IN R
############################################################

# Vector (same data type)
v <- c(10, 20, 30)
typeof(v)

# Character vector
v_char <- c("A", "B", "C")
typeof(v_char)

# Logical vector
v_logical <- c(TRUE, FALSE, TRUE)
typeof(v_logical)


############################################################
# 8. LISTS (mixed types)
############################################################

my_list <- list(
  number = 10,
  name = "Data",
  values = c(1,2,3)
)
my_list
str(my_list)


############################################################
# 9. MATRICES (same data type)
############################################################

vec <- 1:12
mat1 <- matrix(vec, nrow = 3, ncol = 4)
mat1

# Naming rows/columns
rownames(mat1) <- c("R1", "R2", "R3")
colnames(mat1) <- paste0("C", 1:4)
mat1


############################################################
# 10. DATA FRAMES (most important data structure)
############################################################

df <- data.frame(
  ID = 1:5,
  Age = c(21, 22, 23, 24, 25),
  City = c("A","B","A","C","B")
)
df

# Access columns
df$Age
df[1:3, ]
df[,"City"]
df[1,3]


############################################################
# 11. APPLY FAMILY FUNCTIONS
############################################################

# Matrix example
mat_apply <- matrix(1:9, nrow = 3)

# Row sums
apply(mat_apply, 1, sum)

# Column sums
apply(mat_apply, 2, sum)

# lapply (list output)
lapply(df, class)

# sapply (simplified output)
sapply(df, class)

# tapply: group-wise operations
values <- c(10,20,30,40,50,60)
groups <- c("A","A","B","B","C","C")

tapply(values, groups, mean)
tapply(values, groups, sum)
tapply(values, groups, length)


############################################################
# 12. BASIC SUMMARY STATISTICS — SHORT NOTES
############################################################
# These are the most common descriptive statistics used to
# understand the central tendency and spread of numeric data.
#
# mean()   → average value
# median() → 50th percentile (robust to outliers)
# range()  → min and max of data
# min()    → lowest value
# max()    → highest value
# var()    → variance (spread around mean)
# sd()     → standard deviation = sqrt(variance)
#
# Used for quick understanding of how data is centered and
# how much variability it contains.
############################################################

x <- c(2,4,6,8,10)

mean(x)
median(x)
range(x)
min(x)
max(x)
var(x)
sd(x)



############################################################
# 13. QUANTILES — SHORT NOTES
############################################################
# Quantiles split data into equal-sized portions.
# Example quantiles:
#   0.25 → 25th percentile (Q1)
#   0.50 → 50th percentile (median)
#   0.75 → 75th percentile (Q3)
#   1.00 → maximum value
#
# quantile() helps understand distribution shape, detect
# skewness, and identify outliers using quartiles & IQR.
############################################################

x <- c(0.3, 0.5, 0.9, 1.2, 2.3, 5.6, 7.8, 10)
quantile(x, probs = c(0.10, 0.25, 0.5, 0.75, 1.0))



############################################################
# 14. CENTRAL TENDENCY — SHORT NOTES
############################################################
# Mean: arithmetic average (sensitive to extreme values)
# Median: middle-most value, robust to outliers
# Mode: most frequent value (useful for categorical data)
#
# Used to compare datasets (e.g., two colleges' placement %).
# median(x, na.rm=TRUE) removes NA values before computing.
############################################################

# Example from PPT:
collegeA <- c(15, 20, 25, 40, 35)
collegeB <- c(70, 80, 65, 77, 89)

mean(collegeA)
mean(collegeB)

# Median with NA handling
values_with_na <- c(2,4,100,NA)
median(values_with_na, na.rm = TRUE)



############################################################
# 15. MODE — SHORT NOTES
############################################################
# R does not have a built-in mode function, so we create one.
# Mode = value that appears most frequently in the dataset.
#
# Important:
# - Useful for categorical or repeated numeric values.
# - Data can be unimodal, bimodal, or multimodal.
############################################################

get_mode <- function(x){
  ux <- unique(x)
  ux[which.max(tabulate(match(x, ux)))]
}

v <- c(1,2,2,3,3,3,4)
get_mode(v)



############################################################
# 16. GROUPED DATA (MEAN, MEDIAN, MODE) — SHORT NOTES
############################################################
# When data is grouped into class intervals (bins), we cannot
# compute exact statistics. Instead, we approximate using:
#
# Grouped Mean:
#     Σ(f_i * midpoint_i) / N
#
# Steps:
# 1. Define class intervals (breaks)
# 2. Compute frequencies of each class
# 3. Compute midpoints of each class
# 4. Apply grouped mean formula
#
# Used when raw data is unavailable and only class intervals
# (e.g., 0–10, 10–20, etc.) are provided.
############################################################

# Example grouped intervals
group_breaks <- c(0,10,20,30,40)
group_labels <- c("0-10","10-20","20-30","30-40")

data_vals <- c(5,12,17,25,28,32,35)

# Cut into intervals
groups <- cut(data_vals, breaks = group_breaks, labels = group_labels)

# Frequency table
freq <- table(groups)
freq

# Midpoints
midpoints <- c(5,15,25,35)

# Grouped mean
grouped_mean <- sum(freq * midpoints) / sum(freq)
grouped_mean



############################################################
# 17. GROUPED MEDIAN — SHORT NOTES
############################################################
# Used when data is in class intervals.
# Median class = first class where cumulative freq ≥ N/2
#
# Formula:
#   Median = L + [(N/2 – cumulative_freq_before) / f_m] * h
#
# Where:
#   L   = lower boundary of median class
#   h   = class width
#   f_m = frequency of median class
#
# Gives a good approximation of the median when only grouped
# data is available.
############################################################

# Example: Manually supplied frequencies
f <- c(12, 25, 18, 1)
cum_f <- cumsum(f)
N <- sum(f)

# Identify median class
median_class_index <- which(cum_f >= N/2)[1]
median_class_index

# Values from PPT example
L <- 25        # lower boundary of median class
h <- 5         # class width
F_prev <- cum_f[median_class_index - 1]
f_m <- f[median_class_index]

# Grouped median formula
grouped_median <- L + ((N/2 - F_prev) / f_m) * h
grouped_median



############################################################
# 18. GROUPED MODE — SHORT NOTES
############################################################
# Used to estimate the mode for grouped data.
#
# Formula:
#   Mode = L + [(f0 – f(-1)) / (2f0 – f(-1) – f1)] * h
#
# Where:
#   f0   = frequency of modal class
#   f(-1)= freq just before modal class
#   f1   = freq just after modal class
#   L    = lower limit of modal class
#   h    = class width
#
# Useful when most common value lies inside one class interval.
############################################################

# Using PPT example values:
f0  <- 18   # modal class freq
fm1 <- 12   # previous class freq
f1  <- 1    # next class freq
L   <- 25   # lower limit of modal class
h   <- 5    # class width

grouped_mode <- L + ((f0 - fm1) / (2*f0 - fm1 - f1)) * h
grouped_mode



############################################################
# 19. GEOMETRIC MEAN — SHORT NOTES
############################################################
# Geometric Mean (GM) is used for:
# - rates of growth
# - ratios or percentages
# - compounding interest
#
# Formula:
#   GM = exp(mean(log(x)))
#
# Only valid when all values are positive.
############################################################

x <- c(2,4,8)
geo_mean <- exp(mean(log(x)))
geo_mean



############################################################
# 20. HARMONIC MEAN — SHORT NOTES
############################################################
# Harmonic Mean (HM) is used when:
# - averaging rates (speed, density, ratios)
# - values represent "per unit" measurements
#
# Formula:
#   HM = n / Σ(1/x_i)
#
# Gives more weight to smaller values and is suitable for
# datasets involving reciprocal relationships.
############################################################

harmonic_mean <- length(x) / sum(1/x)
harmonic_mean


############################################################
# END OF SCRIPT
############################################################
