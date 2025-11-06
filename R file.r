# Human Activity Recognition Using Smartphones - Tidy Data Project
# run_analysis.R

# Load required libraries
library(dplyr)
library(tidyr)

# Step 0: Download and extract data (if not already done)
if (!file.exists("UCI HAR Dataset")) {
  download.file(
    "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip",
    "UCI_HAR_Dataset.zip"
  )
  unzip("UCI_HAR_Dataset.zip")
}

# Step 1: Read all required files

# Read feature names
features <- read.table("UCI HAR Dataset/features.txt", 
                       col.names = c("index", "feature_name"))

# Read activity labels
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt", 
                             col.names = c("activity_id", "activity_name"))

# Read training data
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", 
                           col.names = "subject_id")
X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", 
                     col.names = "activity_id")

# Read test data
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", 
                          col.names = "subject_id")
X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", 
                    col.names = "activity_id")

# Step 2: Merge training and test sets
X_combined <- rbind(X_train, X_test)
y_combined <- rbind(y_train, y_test)
subject_combined <- rbind(subject_train, subject_test)

# Assign descriptive column names to the features data
names(X_combined) <- features$feature_name

# Step 3: Extract only mean and standard deviation measurements
# Select columns containing "mean()" or "std()"
mean_std_cols <- grep("mean\\(\\)|std\\(\\)", features$feature_name)
X_mean_std <- X_combined[, mean_std_cols]

# Step 4: Use descriptive activity names
y_combined$activity_name <- factor(y_combined$activity_id,
                                  levels = activity_labels$activity_id,
                                  labels = activity_labels$activity_name)

# Step 5: Create complete dataset with descriptive variable names
complete_data <- cbind(subject_combined, 
                      activity = y_combined$activity_name, 
                      X_mean_std)

# Clean up variable names
clean_names <- names(complete_data)
clean_names <- gsub("^t", "TimeDomain_", clean_names)
clean_names <- gsub("^f", "FrequencyDomain_", clean_names)
clean_names <- gsub("Acc", "Accelerometer", clean_names)
clean_names <- gsub("Gyro", "Gyroscope", clean_names)
clean_names <- gsub("Mag", "Magnitude", clean_names)
clean_names <- gsub("-mean\\(\\)", "_Mean", clean_names)
clean_names <- gsub("-std\\(\\)", "_StandardDeviation", clean_names)
clean_names <- gsub("-", "_", clean_names)
clean_names <- gsub("BodyBody", "Body", clean_names)

names(complete_data) <- clean_names

# Step 6: Create independent tidy data set with averages
tidy_averages <- complete_data %>%
  group_by(subject_id, activity) %>%
  summarise(across(everything(), mean, .names = "Average_{.col}"), 
            .groups = 'drop')

# Remove the original columns from the averages (keep only the averages)
tidy_averages <- tidy_averages %>% 
  select(subject_id, activity, starts_with("Average_"))

# Rename the average columns to be more descriptive
names(tidy_averages) <- gsub("^Average_", "", names(tidy_averages))
names(tidy_averages) <- gsub("^TimeDomain_", "MeanTimeDomain_", names(tidy_averages))
names(tidy_averages) <- gsub("^FrequencyDomain_", "MeanFrequencyDomain_", names(tidy_averages))

# Step 7: Write the tidy data to file
write.table(tidy_averages, "tidy_activity_averages.txt", row.names = FALSE)

# Output confirmation
cat("Analysis complete!\n")
cat("Original combined data dimensions:", dim(complete_data), "\n")
cat("Tidy averages data dimensions:", dim(tidy_averages), "\n")
cat("Tidy data saved as 'tidy_activity_averages.txt'\n")

# Display first few rows of the tidy data
cat("\nFirst few rows of the tidy data:\n")
print(head(tidy_averages))