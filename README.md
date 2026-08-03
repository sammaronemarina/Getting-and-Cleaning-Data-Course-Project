Getting and Cleaning Data Course Project

This repository contains:

- run_analysis.R: script used to create the tidy data set
- tidy_data.txt: tidy data set created from the UCI HAR Dataset
- CodeBook.md: description of the variables, data, and transformations performed

The script run_analysis.R performs the following steps:

1. Merges the training and test sets.
2. Extracts measurements on the mean and standard deviation.
3. Uses descriptive activity names.
4. Labels the data set with descriptive variable names.
5. Creates a tidy data set with the average of each variable for each activity and each subject.