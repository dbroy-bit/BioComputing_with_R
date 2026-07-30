# Solution 1

ages <- c(23, 45, 67, 34, 21)

min(ages)
max(ages)
mean(ages)

# Solution 2

dna_seq <- c("A", "T", "G", "C", "G", "C", "A", "T")

seq_lenth <- length(dna_seq)

g_count <- sum(dna_seq == "G")

c_count <- sum(dna_seq == "C")

gc_content <- ((g_count + c_count)/seq_lenth)*100

gc_content


df <- data.frame(Sample = c("S1", "S2", "S3", "S4"),
                 Age = c(22, 31, 44, 56),
                 Disease = c("Healthy", "Disease", "Healthy", "Disease"),
                 BMI = c(20.5, 25.1, 24.8, 27.5),
                 stringsAsFactors = F)
View(df)

mean(df$BMI)

df[df$Age>30,]

rownames(df)

rownames(df) <- df$Sample
df$Sample <- NULL

# colnames(df[3]) <- "Disease Status"

# Sol 5

a <- matrix(1:25, nrow = 5, byrow = T)
print(a)

a[3,]
a[,4]

rowSums(a)
colMeans(a)


arr <- array(1:24, dim = c(3,4,2))
print(arr)

arr[,,2]



# Solution of Challenge 2

# Simulate abundance for 20 bacterial species

set.seed(100)

abundance <- runif(20, min = 0, max = 1)
length(abundance)
typeof(abundance)
class(abundance)
names(abundance) <- paste0("Species_", 1:20)
View(abundance)


# Solution of Challenge 3

set.seed(123)

patient_ages <- sample(20:80, size = 100, replace = TRUE)
print(patient_ages)
range(patient_ages)
typeof(patient_ages)
length(patient_ages)

mean(patient_ages)
median(patient_ages)
sd(patient_ages)

sum(patient_ages>60)
length(patient_ages[patient_ages>60])
