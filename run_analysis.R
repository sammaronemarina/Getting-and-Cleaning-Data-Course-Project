
# ______ P A R T  1: Merges the training and the test sets to create one data set.
# 1. Loading the files:
features <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/features.txt")
activity_labels <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/activity_labels.txt")
X_train <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/train/subject_train.txt")
X_test <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("/Users/msammarone/Desktop/Data_Science/Especializacion Data Science/Cleaning_Data/Evaluacion final/UCI HAR Dataset/test/subject_test.txt")

# Join the datasets
X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

# Naming variables: 
X <- rbind(X_train, X_test)
names(X) <- features$V2

# 3. Creating the new dataset
datas <- cbind(subject, y, X)
names(datas)[1:2] <- c("subject", "activity")

# _______ P A R T  2: Extracts only the measurements on the mean and standard deviation for each measurement. 
cols <- grepl("mean\\(\\)|std\\(\\)", names(datas))
datas_mean_std <- datas[, c(1, 2, which(cols))]

# _______ P A R T  3: Uses descriptive activity names to name the activities in the data set
datas_mean_std$activity <- factor(datas_mean_std$activity, levels = activity_labels$V1, labels = activity_labels$V2)

# _______ P A R T 4: Appropriately labels the data set with descriptive variable names.
names(datas_mean_std) <- gsub("^t", "Time", names(datas_mean_std))
names(datas_mean_std) <- gsub("^f", "Frequency", names(datas_mean_std))
names(datas_mean_std) <- gsub("Acc", "Acceleration", names(datas_mean_std))
names(datas_mean_std) <- gsub("Gyro", "Gyroscope", names(datas_mean_std))
names(datas_mean_std) <- gsub("Mag", "Magnitude", names(datas_mean_std))
names(datas_mean_std) <- gsub("BodyBody", "Body", names(datas_mean_std))
names(datas_mean_std) <- gsub("-mean\\(\\)", "Mean", names(datas_mean_std))
names(datas_mean_std) <- gsub("-std\\(\\)", "STD", names(datas_mean_std))
names(datas_mean_std) <- gsub("-", "", names(datas_mean_std))

# _________ P A R T  5: From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.
tidy_data <- aggregate(. ~ subject + activity, data = datas_mean_std, mean)
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)


