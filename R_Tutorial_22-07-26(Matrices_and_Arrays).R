# ------------------------------------------------------------
# Matrices in R
# ------------------------------------------------------------

# Definition of Matrices in R:
# ============================

# --> Two dimensional object with homogenous data types.
# --> To create a matrix use the function matrix()
# --> matrix() creates a matrix from the given set of values.

# Syntax:
# -------
# matrix(data, nrow, ncol, byrow, dimnames)

# Arguments:
# ----------
# data
#     Input vector which becomes the data elements of the matrix.
#
# nrow
#     The desired number of rows.
#
# ncol
#     The desired number of columns.
#
# byrow
#     Logical. If FALSE (default), matrix is filled by columns;
#     If TRUE, matrix is filled by rows.
#
# dimnames
#     Names assigned to the rows and columns.

# Create a matrix only with data



############################################################
# MATRICES IN R — CODE WITH COMMENTS
############################################################

# A matrix is a 2D homogeneous data structure in R.
# Created using: matrix(data, nrow, ncol, byrow, dimnames)

# Create a matrix only with data (data argument optional)
matrix(data = c(1,2,3,4))
matrix(c(1,2,3,4))

# Create matrix with nrow and ncol
matrix(c(1,2,3,4,5,6), nrow = 2, ncol = 3)

# Only nrow is enough, ncol auto-calculated
matrix(c(1,2,3,4,5,6), nrow = 2)

# Store matrix in a variable
a <- matrix(c(1,2,3,4,5,6), nrow = 2)
print(a)

# Short form using integer sequences
matrix(c(1:10), nrow = 5)
matrix(1:10, nrow = 5)

# Fill by rows instead of columns
matrix(1:10, byrow = TRUE)   # Row-wise
matrix(1:10, nrow = 5, byrow = FALSE)  # Column-wise (default)
matrix(1:10, ncol = 5, byrow = TRUE)

# Matrix with row names & column names
matrix(1:10, ncol = 5, byrow = TRUE,
       dimnames = list(c("A","B"),
                       c("C","D","E","F","G")))

matrix(1:10, ncol = 5, byrow = TRUE,
       dimnames = list(LETTERS[1:2], LETTERS[3:7]))

# Check or assign row and column names
a <- matrix(1:10, ncol = 5, byrow = TRUE,
            dimnames = list(LETTERS[1:2], LETTERS[3:7]))

print(a)
typeof(a)
class(a)
mode(a)
rownames(a)
colnames(a)

# Update row & column names
rownames(a) <- c("row1", "row2")
colnames(a) <- c("col1","col2","col3","col4","col5")
a

# Assign new row/column names
a <- matrix(1:10, ncol = 5, byrow = TRUE)
rownames(a) <- LETTERS[20:21]
colnames(a) <- LETTERS[22:26]
a

# Assign names using variables
a <- matrix(11:20, ncol = 5, byrow = TRUE)
x <- c("r1", "r2")
y <- c("c1","c2","c3","c4","c5")
rownames(a) <- x
colnames(a) <- y
a

# Insert dimnames directly
a <- matrix(21:30, ncol = 5, byrow = TRUE, dimnames = list(x, y))
a

# Remove row/column names
rownames(a) <- NULL
colnames(a) <- NULL
a


############################################################
# MATRIX CREATION WITHOUT ARGUMENT NAMES
############################################################
matrix(1:10, 2)
matrix(1:10, 5)
matrix(1:10, 2, 5)
matrix(1:10, 2, 5, TRUE)
matrix(1:10, 2, 5, TRUE, list(c("a","b")))
matrix(1:10, 2, 5, TRUE, list(x, y))


############################################################
# TRANSPOSE OF A MATRIX
############################################################
# t() — interchange rows & columns

m1 <- matrix(1:10, nrow = 2, ncol = 5, byrow = TRUE, dimnames = list(x, y))
m1
t(m1)

m2 <- matrix(11:20, nrow = 2, ncol = 5, byrow = FALSE, dimnames = list(x, y))
m2
t(m2)

# Effect when elements < required cells (recycle warning)
a <- matrix(1:10, 2, TRUE)    # Recycle warning example
a <- matrix(1:10, nrow = 2, TRUE)
a <- matrix(1:10, 2, 5, TRUE)
a


############################################################
# HETEROGENEOUS DATA — MATRIX TYPE COERCION
############################################################
a <- matrix(c(1,2,3,"A","B","C"), 2)
a
typeof(a)  # character

a <- matrix(c("Data", 2+3i, TRUE, 20, 30L, FALSE), 3)
print(a)
typeof(a)  # coerced to character

a <- matrix(c(TRUE, 20, 30L, FALSE), 2)
print(a)
typeof(a)  # numeric (logical converted to 0/1)


############################################################
# CASES WITH NON-DIVISIBLE ELEMENT COUNT (WARNINGS)
############################################################
matrix(1:3, 3, 3)     # Perfect fit
matrix(1:3, 3, 3, TRUE)

matrix(1:5, 2, 3)     # WARNING (recycling)
matrix(1:5, 2, 5)
matrix(1:5, 2, 3)

matrix(1:10, 2, 5)    # OK
matrix(1:10, 3, 4)    # WARNING (recycling)
matrix(1:10, 5, 4)
matrix(1:10, 5, 4, TRUE)


# ------------------------------------------------------------
# Dimensions of a Matrix
# ------------------------------------------------------------

# --> Used to retrieve or set the number of rows and columns of a matrix.
# --> We use the function dim() for this purpose.
#
# Retrieve dimension:
# dim(x)
#
# Set/modify dimension:
# dim(x) <- value


############################################################
# DIMENSIONS OF A MATRIX
############################################################

# Check the dimensions of a matrix
dim(a)

# Assign dimensions to a vector (convert to matrix)
x <- 1:12
dim(x) <- c(3,4)
x


############################################################
# ACCESSING MATRIX ELEMENTS
############################################################
# Elements of a matrix can be accessed using row & column index:
# m[row, column]

# Create dynamic row and column names
row_names <- paste0("row", 1:3)
col_names <- paste0("col", 1:3)

# Create matrix with dimnames
m1 <- matrix(data = 1:9, nrow = 3, ncol = 3, 
             byrow = TRUE, dimnames = list(row_names, col_names))
print(m1)

# Element access examples
m1[1]       # first element (column-wise reading)
m1[1,1]     # 1st row, 1st column
m1[1,2]     # 1st row, 2nd column
m1[3,2]     # 3rd row, 2nd column

# Access full column (2nd column)
m1[,2]
m1[c(1,2,3),2]
m1[1:3,2]

# Selected rows and columns
m1[c(1,3),2]        # 1st & 3rd row, 2nd col
m1[1, c(2,3)]       # 1st row, col 2 & 3
m1[c(2,3), c(2,3)]  # submatrix (rows 2,3 and cols 2,3)
m1[c(1,3), c(1,3)]  # diagonal submatrix

# Row / Column extraction
m1[1,]      # full 1st row
m1[,3]      # full 3rd column

# Exclude row index
m1[-2, 2:3] # remove 2nd row, show col 2 and 3

# Access elements using row & column names
rownames(m1)
colnames(m1)

# Another matrix with heterogeneous data
m2 <- matrix(c(1,2+3i,3L,TRUE,"HI", "BYE"), nrow = 3)
m2
typeof(m2)
typeof(m2[2,1])

# Add row and column names
rownames(m2) <- LETTERS[1:3]
colnames(m2) <- LETTERS[4:5]
m2

# Accessing using names
m2[c("A","C"), "E"]
m2[c("A","C"), "D"]

# Logical indexing
m1
m1[c(TRUE, FALSE), c(FALSE, TRUE, TRUE)] 
m1[c(FALSE,FALSE,FALSE), c(TRUE,TRUE,TRUE)]  # Only column headers visible


############################################################
# MATRIX MANIPULATIONS (ARITHMETIC)
############################################################
# Mathematical operations on matrices:
# They must have the same dimensions

a <- matrix(1:9, 3, dimnames = list(LETTERS[1:3], LETTERS[4:6]))
b <- matrix(11:19, 3, dimnames = list(LETTERS[21:23], LETTERS[24:26]))
a
b

# Addition
c <- a + b
c

# Subtraction
d <- b - a
d

# Element-wise multiplication
e <- a * b
e

# Element-wise division
f <- b / a
f

# Different dimensions → ERROR
a <- matrix(1:12, 3)
# a + b  # Will produce an error due to dimension mismatch


############################################################
# UPDATE MATRIX ELEMENTS
############################################################
a <- matrix(1:12, 3)

# Update an element
a[1,1] <- 12
a

# Attempt to assign NULL (invalid for matrix elements)
# a[1,2] <- NULL  # This will throw an error

# Assign NA
a[1,2] <- NA
a

# Replace full 3rd row
a[3,] <- c(4,7,10,13)
a


# ------------------------------------------------------------
# ARRAYS IN R
# ------------------------------------------------------------

# --> Multidimensional object with homogeneous data types.
# --> An array can have one, two, or more dimensions.
# --> It is similar to a vector but with dimension attributes.
# --> One-dimensional array behaves like a vector.
# --> Two-dimensional array behaves like a matrix.
# --> An array is created using the array() function.

# Syntax:
# -------
# array(data, dim, dimnames)

# Arguments:
# ----------
# data:
#     --> A vector that provides values for the array.
#
# dim:
#     --> Specifies dimensions of the array (number of rows, cols, etc.)
#
# dimnames:
#     --> NULL or names for each dimension.

# Example:
# Create an array with two 3×3 matrices stacked together.


a <- array(c("PGD", "IIITD"), dim = c(3,3,2))
# it creates 2 rectangular matrices each with 3 rows and 3 columns
print(a)
dim(a)
length(a)
typeof(a)	# character
class(a)	# array

# Create two vectors of different lengths.

a <- 1:3
b <- 4:9
# Take these vectors as input to the array.
c <- array(c(a,b),dim = c(3,3,2))
print(c)

a <- 1:3
b <- 4:9
# Take these vectors as input to the array.
c <- array(c(a,b),dim = c(3,3,3))
print(c)
dim(c)
length(c)
typeof(c)	# integer
class(c)	# array


############################################################
# ARRAYS — COLUMN NAMES & ROW NAMES
############################################################

# --> Using dimnames parameter, we can assign names to rows,
#     columns and matrix layers in an array.

# Create two vectors of different lengths
a <- 1:3
b <- 4:9

# Create an array of two 3×3 matrices with row, column & matrix names
c <- array(c(a, b),
           dim = c(3, 3, 2),
           dimnames = list(c("R1","R2","R3"), 
                           c("C1","C2","C3"),
                           c("M1","M2")))
print(c)
dim(c)

# Custom names using vectors
x <- c("ROW1","ROW2","ROW3")
y <- c("COL1","COL2","COL3")
z <- c("Matrix1","Matrix2")

# Create array with custom dimnames
c <- array(c(a, b), dim = c(3, 3, 2), dimnames = list(x, y, z))
print(c)
dim(c)
length(c)
typeof(c)  # integer
class(c)   # array


############################################################
# ACCESSING ARRAY ELEMENTS
############################################################
# Using [row, column, matrix]

# First row of second matrix
c[1,,2]

# Second column of first matrix
c[,2,1]

# Element [row1, col2, matrix1]
c[1,2,1]

# Element [row3, col2, matrix2]
c[3,2,2]

# Extract full matrices
c[,,1]   # 1st matrix
c[,,2]   # 2nd matrix

# Multiple rows from 2nd matrix
c[1:2,,2]

# Selected columns in 1st matrix
c[,c(1,3),1]

# Selected rows in both matrices
c[2:3,,]

# Selected columns in both matrices
c[,c(1,3),]

# Print entire array
c[,,]


############################################################
# MANIPULATING ARRAY ELEMENTS
############################################################
# --> Operations on arrays are performed through matrix extraction.

# Create matrices from array
m1 <- c[,,1]
m2 <- c[,,2]

# Add extracted matrices
result <- m1 + m2
print(result)

# Create another array for demonstration
d <- array(11:22, dim = c(3,3,2))

# Perform operation between elements from both arrays
m1 <- c[,,2]
m2 <- d[,,2]
result <- m1 + m2
print(result)


############################################################
# APPLY() ON ARRAYS — CALCULATIONS
############################################################
# --> apply() is used to perform calculations across array elements
# Syntax:
# apply(X, MARGIN, FUN)
#
# MARGIN:
#   1 → Rows
#   2 → Columns
#   c(1,2) → Rows & Columns (matrix-wise)

print(c)

# Sum of rows across all matrices
d <- apply(c, 1, sum)
print(d)

# Sum of columns across all matrices
e <- apply(c, 2, sum)
print(e)

# Sum of all elements by rows & columns (returns a matrix)
f <- apply(c, c(1,2), sum)
print(f)

# Alternate dimension order
g <- apply(c, c(2,1), sum)
print(g)

# Transpose of matrix f
print(t(f))


