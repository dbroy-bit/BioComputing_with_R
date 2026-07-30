###############################################################################
# Healthcare dataset — Sections 1 to 20 pipeline
# File expected: "/mnt/data/healthcare_realtime_dataset.csv"
# Output: summary CSVs, imputed sample CSVs, and plots saved to working dir
###############################################################################

# ------------------------
# 0. Setup: packages (install if needed)
# ------------------------
# Uncomment to install
# install.packages(c("data.table","readr","dplyr","VIM","missForest","ggplot2","writexl"))

library(data.table)   # fast I/O & data manipulation
library(readr)        # csv reading
library(dplyr)        # tidy verbs
library(VIM)          # kNN imputation
library(missForest)   # RF imputation
library(ggplot2)      # plotting
library(writexl)      # optional export xlsx
library(ggplot2)

# ------------------------
# 1. LOAD DATA (SECTION 1)
# ------------------------
data_path <- "healthcare_realtime_dataset.csv"

# Read into data.table for speed
dt <- fread(data_path, stringsAsFactors = FALSE)

# Print first rows and basic info
print("Preview of dataset:")
print(head(dt, 5))
print(paste("Rows:", nrow(dt), "Cols:", ncol(dt)))
str(dt)

# ------------------------
# 2. BASIC STRUCTURE & FEATURE INFO (SECTION 2)
# ------------------------
# Column names, types, and summary statistics
cols <- colnames(dt)
print("Column names:")
print(cols)

# Data types by column
print("Column classes:")
print(sapply(dt, class))

# Summary (numeric summaries and factor counts)
summary(dt)

# ------------------------
# 3. IDENTIFY MISSING VALUES (SECTION 3)
# ------------------------
# Count missing per column
na_counts <- colSums(is.na(dt))
print("NA counts per column:")
print(na_counts)

# Total missing
print(paste("Total missing:", sum(na_counts)))

# Rows with any NA (count only)
print(paste("Rows with at least one NA:", sum(!complete.cases(dt))))

# ------------------------
# 4. REMOVE MISSING ROWS (SECTION 4) -- demonstration
# ------------------------
# Create dataset with all NA rows removed (may be much smaller)
dt_no_na <- na.omit(dt)
print(paste("Rows after na.omit:", nrow(dt_no_na)))

# Save a small sample of this cleaned data for display
fwrite(dt_no_na[1:200, ], "dt_no_na_sample.csv")

# ------------------------
# 5. SIMPLE IMPUTATION: mean imputation for numeric columns (SECTION 5)
# ------------------------
# Make a copy so original remains unchanged
dt_mean_imp <- copy(dt)

# Identify numeric columns to impute
numeric_cols <- names(dt_mean_imp)[sapply(dt_mean_imp, is.numeric)]

# Impute NA with column mean (numeric columns only)
for (col in numeric_cols) {
  if (any(is.na(dt_mean_imp[[col]]))) {
    mean_val <- mean(dt_mean_imp[[col]], na.rm = TRUE)
    # Replace NA entries by mean
    dt_mean_imp[is.na(get(col)), (col) := mean_val]
  }
}

# Verify no NAs in numeric columns (that we targeted)
print("NA counts after mean imputation (numeric cols):")
print(colSums(is.na(dt_mean_imp[, ..numeric_cols])))

# Save summary
fwrite(as.data.table(colMeans(dt_mean_imp[, ..numeric_cols], na.rm = TRUE)), 
       "mean_imputed_numeric_means.csv")

# ------------------------
# 6. ADVANCED IMPUTATION: kNN and Random Forest (SECTION 6)
# ------------------------
# Prepare: convert character columns to factors where appropriate for missForest
# We'll run both methods on manageable random samples and save results.

set.seed(2025)

# ---------- kNN (VIM) on sample ----------
sample_k_size <- 5000   # size to demonstrate kNN
sample_k <- dt[sample(.N, min(sample_k_size, .N))]

# Convert character columns to factors where appropriate for kNN
# kNN can handle factors/characters; VIM's kNN prefers factors for categorical
char_cols <- names(sample_k)[sapply(sample_k, is.character)]
for (cname in char_cols) sample_k[[cname]] <- as.factor(sample_k[[cname]])

# Run kNN imputation (default k=5). imp_var=FALSE avoids generating extra indicator columns.
cat("Running kNN imputation on sample (this may take some time)...\n")
sample_k_knn <- kNN(as.data.frame(sample_k), k = 5, imp_var = FALSE)

# Convert back to data.table and write sample result
sample_k_knn_dt <- as.data.table(sample_k_knn)
fwrite(sample_k_knn_dt, "sample_k_knn_imputed.csv")
cat("kNN imputed sample saved: sample_k_knn_imputed.csv\n")

# ---------- Random Forest (missForest) on sample ----------
sample_rf_size <- 5000   # smaller sample for RF to control runtime
sample_rf <- dt[sample(.N, min(sample_rf_size, .N))]

# Convert character columns to factors for missForest
char_cols_rf <- names(sample_rf)[sapply(sample_rf, is.character)]
for (cname in char_cols_rf) sample_rf[[cname]] <- as.factor(sample_rf[[cname]])

# Run missForest (it prints progress)
cat("Running missForest imputation on sample (this may take several minutes)...\n")
rf_res <- missForest(as.data.frame(sample_rf))
sample_rf_imputed <- as.data.table(rf_res$ximp)

# Save RF sample imputed dataset
fwrite(sample_rf_imputed, "sample_rf_imputed.csv")
cat("Random Forest imputed sample saved: sample_rf_imputed.csv\n")

# ------------------------
# 7. DATA TYPES & STRUCTURES DEMOS (SECTION 7)
# ------------------------
# Show a small table of classes and counts for categorical vars
cat("Class table for Diagnosis and Outcome:\n")
print(table(dt$Diagnosis, useNA = "ifany")[1:10])
print(table(dt$Outcome, useNA = "ifany"))

# Convert Outcome to factor for downstream tasks if not already
if (!is.factor(dt$Outcome)) dt$Outcome <- as.factor(dt$Outcome)

# ------------------------
# 8. APPLY-FAMILY & GROUP-WISE OPERATIONS (SECTION 8)
# ------------------------
# Example: groupwise mean and sd of Glucose by Diagnosis (top 10 diagnoses)
group_stats <- dt %>%
  group_by(Diagnosis) %>%
  summarise(
    n = n(),
    mean_glucose = mean(Glucose, na.rm = TRUE),
    sd_glucose = sd(Glucose, na.rm = TRUE)
  ) %>%
  arrange(desc(n))

# Save group stats
write_xlsx(list(group_stats = as.data.frame(group_stats)), "group_stats_by_diagnosis.xlsx")
fwrite(as.data.table(group_stats), "group_stats_by_diagnosis.csv")

# Also demonstrate tapply for Score by Group

glucose_by_diagnosis <- with(dt, tapply(Glucose, Diagnosis, mean, na.rm = TRUE))
print(glucose_by_diagnosis)


hr_by_diagnosis <- with(dt, tapply(HeartRate, Diagnosis, mean, na.rm = TRUE))
print(hr_by_diagnosis)


stay_by_diagnosis <- with(dt, tapply(HospitalStay_Days, Diagnosis, mean, na.rm = TRUE))
print(stay_by_diagnosis)


# ------------------------
# 9-11 / 12. BASIC SUMMARY STATISTICS (SECTION 12)
# ------------------------
# Choose numeric column: SystolicBP
col_num <- "SystolicBP"
vec <- dt[[col_num]]

# Compute and print
cat("Summary statistics for", col_num, ":\n")
cat("Mean:", mean(vec, na.rm = TRUE), "\n")
cat("Median:", median(vec, na.rm = TRUE), "\n")
cat("Range:", range(vec, na.rm = TRUE), "\n")
cat("Min:", min(vec, na.rm = TRUE), " Max:", max(vec, na.rm = TRUE), "\n")
cat("Variance:", var(vec, na.rm = TRUE), " SD:", sd(vec, na.rm = TRUE), "\n")

# ------------------------
# 13. QUANTILES (SECTION 13)
# ------------------------
quantiles <- quantile(vec, probs = c(0.01,0.05,0.1,0.25,0.5,0.75,0.9,0.99), na.rm = TRUE)
print("SystolicBP quantiles:")
print(quantiles)
fwrite(as.data.table(as.list(quantiles)), "systolicbp_quantiles.csv")

# ------------------------
# 14. CENTRAL TENDENCY EXAMPLE (SECTION 14)
# ------------------------

set.seed(42)

# Create two random subsamples
samp_A <- dt[sample(.N, 3000)]
samp_B <- dt[sample(.N, 3000)]

# Compare mean & median of Glucose
cat("Mean Glucose sample A:", mean(samp_A$Glucose, na.rm = TRUE), "\n")
cat("Mean Glucose sample B:", mean(samp_B$Glucose, na.rm = TRUE), "\n")

cat("Median Glucose sample A:", median(samp_A$Glucose, na.rm = TRUE), "\n")
cat("Median Glucose sample B:", median(samp_B$Glucose, na.rm = TRUE), "\n")



# ------------------------
# 15. MODE (UNGROUPED) (SECTION 15)
# ------------------------
get_mode <- function(x) {
  ux <- unique(x)
  ux[which.max(tabulate(match(x, ux)))]
}
# Mode of Diagnosis
diag_mode <- get_mode(dt$Diagnosis)
cat("Mode of Diagnosis:", diag_mode, "\n")

# ------------------------
# 16. GROUPED DATA (MEAN) (SECTION 16)
# ------------------------
# Create age groups and compute grouped mean of Income
dt <- dt %>% mutate(Age_group = cut(Age, breaks = seq(0,100,by = 10), right = FALSE))
age_freq <- dt %>% group_by(Age_group) %>% summarise(freq = n()) %>% arrange(Age_group)
age_freq_dt <- as.data.table(age_freq)

# midpoints for age groups (compute from breaks)
age_low <- as.numeric(sub("\\[(\\d+),.*", "\\1", as.character(age_freq_dt$Age_group)))
midpoints <- age_low + 5
grouped_mean_age_income <- sum(age_freq_dt$freq * midpoints, na.rm = TRUE) / sum(age_freq_dt$freq, na.rm = TRUE)
cat("Grouped mean (approx) based on age groups midpoints:", grouped_mean_age_income, "\n")
fwrite(age_freq_dt, "age_group_freq.csv")

# ------------------------
# 17. GROUPED MEDIAN (SECTION 17)
# ------------------------
N_total <- sum(age_freq_dt$freq)
cumfreq <- cumsum(age_freq_dt$freq)
median_class_idx <- which(cumfreq >= N_total/2)[1]
L <- age_low[median_class_idx]
h <- 10
F_prev <- ifelse(median_class_idx > 1, cumfreq[median_class_idx - 1], 0)
f_m <- age_freq_dt$freq[median_class_idx]
grouped_median_age <- L + ((N_total/2 - F_prev) / f_m) * h
cat("Grouped median (approx):", grouped_median_age, "\n")

# ------------------------
# 18. GROUPED MODE (SECTION 18)
# ------------------------
modal_idx <- which.max(age_freq_dt$freq)
f0 <- age_freq_dt$freq[modal_idx]
f_prev <- ifelse(modal_idx > 1, age_freq_dt$freq[modal_idx - 1], 0)
f_next <- ifelse(modal_idx < nrow(age_freq_dt), age_freq_dt$freq[modal_idx + 1], 0)
L_mode <- age_low[modal_idx]
h_mode <- 10
grouped_mode_age <- L_mode + ((f0 - f_prev) / (2*f0 - f_prev - f_next)) * h_mode
cat("Grouped mode (approx):", grouped_mode_age, "\n")

# ------------------------
# 19. GEOMETRIC MEAN (SECTION 19)
# ------------------------

hr_pos <- na.omit(dt$HeartRate)
hr_sample <- hr_pos[1:min(200000, length(hr_pos))]
geo_mean_hr <- exp(mean(log(hr_sample)))
cat("Geometric mean (Heart Rate sample):", geo_mean_hr, "\n")

stay_pos <- dt$HospitalStay_Days[dt$HospitalStay_Days > 0]
stay_sample <- stay_pos[1:min(200000, length(stay_pos))]
geo_mean_stay <- exp(mean(log(stay_sample)))
cat("Geometric mean (Hospital Stay):", geo_mean_stay, "\n")


# ------------------------
# 20. HARMONIC MEAN (SECTION 20)
# ------------------------

# Glucose is positive numeric: good for harmonic mean
glucose_pos <- na.omit(dt$Glucose)

# sample subset (e.g., first 200,000 values)
glucose_sample <- glucose_pos[1:min(200000, length(glucose_pos))]

# harmonic mean formula: n / sum(1/x)
harmonic_mean_glucose <- length(glucose_sample) / sum(1 / glucose_sample)

cat("Harmonic mean (Glucose sample):", harmonic_mean_glucose, "\n")

hr_pos <- na.omit(dt$HeartRate)
hr_sample <- hr_pos[1:min(200000, length(hr_pos))]
harmonic_mean_hr <- length(hr_sample) / sum(1 / hr_sample)
cat("Harmonic mean (Heart Rate sample):", harmonic_mean_hr, "\n")

stay_pos <- dt$HospitalStay_Days[dt$HospitalStay_Days > 0]   # remove 0 values
stay_sample <- stay_pos[1:min(200000, length(stay_pos))]
harmonic_mean_stay <- length(stay_sample) / sum(1 / stay_sample)
cat("Harmonic mean (Hospital Stay sample):", harmonic_mean_stay, "\n")



# ----------------------------------------------------------
# GLOBAL THEME: Times New Roman, Size 14, Bold Titles/Axes, Border
# ----------------------------------------------------------
theme_set(
  theme_gray(base_family = "Times New Roman", base_size = 14) +
    theme(
      plot.title = element_text(face = "bold"),
      axis.title.x = element_text(face = "bold"),
      axis.title.y = element_text(face = "bold"),
      panel.border = element_rect(color = "black", fill = NA, linewidth = 1)
    )
)

# ----------------------------------------------------------
# 1. Histogram of Age
# ----------------------------------------------------------
ggplot(dt, aes(x = Age)) +
  geom_histogram(bins = 30, fill = "steelblue", color = "black", na.rm = TRUE) +
  ggtitle("Age Distribution in Healthcare Dataset") +
  xlab("Age (years)") +
  ylab("Count")


# Prepare top 6 diagnoses for repeated plots
top_diag <- names(sort(table(dt$Diagnosis), decreasing = TRUE))[1:6]


# ----------------------------------------------------------
# 2. Boxplot: Glucose by Diagnosis (Top 6)
# ----------------------------------------------------------
ggplot(dt[Diagnosis %in% top_diag], aes(x = Diagnosis, y = Glucose)) +
  geom_boxplot(fill = "lightblue", outlier.size = 0.6, na.rm = TRUE) +
  ggtitle("Glucose Levels by Diagnosis (Top 6)") +
  xlab("Diagnosis") +
  ylab("Glucose (mg/dL)") +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))


# ----------------------------------------------------------
# 3. Boxplot: Heart Rate by Diagnosis (Top 6)
# ----------------------------------------------------------
ggplot(dt[Diagnosis %in% top_diag], aes(x = Diagnosis, y = HeartRate)) +
  geom_boxplot(fill = "orange", outlier.size = 0.6, na.rm = TRUE) +
  ggtitle("Heart Rate by Diagnosis (Top 6)") +
  xlab("Diagnosis") +
  ylab("Heart Rate (bpm)") +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))


# ----------------------------------------------------------
# 4. Boxplot: Oxygen Saturation (SpO2) by Diagnosis (Top 6)
# ----------------------------------------------------------
ggplot(dt[Diagnosis %in% top_diag], aes(x = Diagnosis, y = OxygenSaturation)) +
  geom_boxplot(fill = "lightgreen", outlier.size = 0.6, na.rm = TRUE) +
  ggtitle("Oxygen Saturation (SpO₂) by Diagnosis (Top 6)") +
  xlab("Diagnosis") +
  ylab("SpO₂ (%)") +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))


# ----------------------------------------------------------
# 5. Boxplot: Hospital Stay Days by Diagnosis (Top 6)
# ----------------------------------------------------------
ggplot(dt[Diagnosis %in% top_diag], aes(x = Diagnosis, y = HospitalStay_Days)) +
  geom_boxplot(fill = "violet", outlier.size = 0.6, na.rm = TRUE) +
  ggtitle("Hospital Stay Duration by Diagnosis (Top 6)") +
  xlab("Diagnosis") +
  ylab("Hospital Stay (Days)") +
  theme(axis.text.x = element_text(angle = 25, hjust = 1))


# ----------------------------------------------------------
# 6. Missingness Bar Chart (per variable)
# ----------------------------------------------------------
na_df <- data.frame(
  variable = names(dt),
  missing = colSums(is.na(dt))
)

ggplot(na_df, aes(x = reorder(variable, -missing), y = missing)) +
  geom_col(fill = "firebrick") +
  ggtitle("Missing Values per Variable") +
  xlab("Variable") +
  ylab("Missing Count") +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))


# ----------------------------------------------------------
# 7. Scatter Plot: Systolic vs Diastolic Blood Pressure
# ----------------------------------------------------------
ggplot(dt, aes(x = SystolicBP, y = DiastolicBP)) +
  geom_point(alpha = 0.3, color = "darkblue", na.rm = TRUE) +
  ggtitle("Systolic vs Diastolic Blood Pressure") +
  xlab("Systolic BP (mmHg)") +
  ylab("Diastolic BP (mmHg)")


# ----------------------------------------------------------
# 8. Histogram of Glucose Values
# ----------------------------------------------------------
ggplot(dt, aes(x = Glucose)) +
  geom_histogram(bins = 40, fill = "darkcyan", color = "black", na.rm = TRUE) +
  ggtitle("Distribution of Glucose Levels") +
  xlab("Glucose (mg/dL)") +
  ylab("Count")

# ------------------------
# Save a short summary report CSVs
# ------------------------
# NA counts
fwrite(as.data.table(t(na_counts)), "na_counts.csv")

# Group stats saved earlier; also save basic column summary to csv
basic_summary <- data.frame(
  variable = names(dt),
  class = sapply(dt, class),
  n_missing = colSums(is.na(dt))
)
fwrite(as.data.table(basic_summary), "basic_column_summary.csv")

# ------------------------
# Save imputation samples (already saved), and final message
# ------------------------
cat("All processing complete. Key outputs saved to working directory:\n")
cat("- sample_k_knn_imputed.csv (kNN sample imputed)\n")
cat("- sample_rf_imputed.csv (RandomForest sample imputed)\n")
cat("- age_group_freq.csv, group_stats_by_diagnosis.csv/xlsx\n")
cat("- systolicbp_quantiles.csv, na_counts.csv, basic_column_summary.csv\n")
cat("- Plots: plot_age_hist.png, plot_income_by_diagnosis.png, plot_missingness_bar.png\n")

