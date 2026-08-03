Code Book

Data Source

The data used in this project come from the Human Activity Recognition Using Smartphones Dataset.

Variables

subject
Identifier of the subject who performed the activity.

activity
Name of the activity performed.

All remaining variables are averaged measurements extracted from the original dataset. Only variables containing mean() and std() measurements were retained.

Transformations Performed

1. Merged the training and test datasets.
2. Merged subject, activity, and measurement data into one dataset.
3. Assigned descriptive variable names using features.txt.
4. Extracted only variables containing mean() and std().
5. Replaced activity codes with descriptive activity names.
6. Renamed variables to make them more descriptive.
7. Created a second tidy dataset containing the average of each variable for each activity and each subject.