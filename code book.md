# Code Book: Human Activity Recognition Using Smartphones Tidy Data

## Study Design

The original data was collected from accelerometers and gyroscopes in Samsung Galaxy S II smartphones worn by 30 volunteers aged 19-48 years. Each person performed six activities (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING) while the smartphone captured 3-axial linear acceleration and 3-axial angular velocity.

## Data Processing Steps

1. **Merging**: Training and test datasets were combined
2. **Extraction**: Only mean and standard deviation measurements were selected
3. **Labeling**: Descriptive activity names and variable names were applied
4. **Summarization**: A second tidy dataset was created with averages for each variable by activity and subject

## Variables

### Identifier Variables
- `subject_id`: Integer 1-30 representing the study participant
- `activity`: Factor with 6 levels describing the activity performed

### Measurement Variables
All measurement variables are normalized and bounded within [-1,1]. They represent the average of each variable for each activity and each subject.

#### Time Domain Signals (prefixed with "MeanTimeDomain_")
- `MeanTimeDomain_BodyAccelerometer_Mean_X/Y/Z`: Mean body acceleration signals
- `MeanTimeDomain_BodyAccelerometer_StandardDeviation_X/Y/Z`: Standard deviation of body acceleration
- `MeanTimeDomain_GravityAccelerometer_Mean_X/Y/Z`: Mean gravity acceleration signals
- `MeanTimeDomain_GravityAccelerometer_StandardDeviation_X/Y/Z`: Standard deviation of gravity acceleration
- `MeanTimeDomain_BodyAccelerometerJerk_Mean_X/Y/Z`: Mean body acceleration jerk signals
- `MeanTimeDomain_BodyAccelerometerJerk_StandardDeviation_X/Y/Z`: Standard deviation of body acceleration jerk
- `MeanTimeDomain_BodyGyroscope_Mean_X/Y/Z`: Mean body gyroscope signals
- `MeanTimeDomain_BodyGyroscope_StandardDeviation_X/Y/Z`: Standard deviation of body gyroscope
- `MeanTimeDomain_BodyGyroscopeJerk_Mean_X/Y/Z`: Mean body gyroscope jerk signals
- `MeanTimeDomain_BodyGyroscopeJerk_StandardDeviation_X/Y/Z`: Standard deviation of body gyroscope jerk
- `MeanTimeDomain_BodyAccelerometerMagnitude_Mean`: Mean body acceleration magnitude
- `MeanTimeDomain_BodyAccelerometerMagnitude_StandardDeviation`: Standard deviation of body acceleration magnitude
- `MeanTimeDomain_GravityAccelerometerMagnitude_Mean`: Mean gravity acceleration magnitude
- `MeanTimeDomain_GravityAccelerometerMagnitude_StandardDeviation`: Standard deviation of gravity acceleration magnitude
- `MeanTimeDomain_BodyAccelerometerJerkMagnitude_Mean`: Mean body acceleration jerk magnitude
- `MeanTimeDomain_BodyAccelerometerJerkMagnitude_StandardDeviation`: Standard deviation of body acceleration jerk magnitude
- `MeanTimeDomain_BodyGyroscopeMagnitude_Mean`: Mean body gyroscope magnitude
- `MeanTimeDomain_BodyGyroscopeMagnitude_StandardDeviation`: Standard deviation of body gyroscope magnitude
- `MeanTimeDomain_BodyGyroscopeJerkMagnitude_Mean`: Mean body gyroscope jerk magnitude
- `MeanTimeDomain_BodyGyroscopeJerkMagnitude_StandardDeviation`: Standard deviation of body gyroscope jerk magnitude

#### Frequency Domain Signals (prefixed with "MeanFrequencyDomain_")
- `MeanFrequencyDomain_BodyAccelerometer_Mean_X/Y/Z`: Mean body acceleration signals (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometer_StandardDeviation_X/Y/Z`: Standard deviation of body acceleration (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerJerk_Mean_X/Y/Z`: Mean body acceleration jerk signals (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerJerk_StandardDeviation_X/Y/Z`: Standard deviation of body acceleration jerk (frequency domain)
- `MeanFrequencyDomain_BodyGyroscope_Mean_X/Y/Z`: Mean body gyroscope signals (frequency domain)
- `MeanFrequencyDomain_BodyGyroscope_StandardDeviation_X/Y/Z`: Standard deviation of body gyroscope (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerMagnitude_Mean`: Mean body acceleration magnitude (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerMagnitude_StandardDeviation`: Standard deviation of body acceleration magnitude (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerJerkMagnitude_Mean`: Mean body acceleration jerk magnitude (frequency domain)
- `MeanFrequencyDomain_BodyAccelerometerJerkMagnitude_StandardDeviation`: Standard deviation of body acceleration jerk magnitude (frequency domain)
- `MeanFrequencyDomain_BodyGyroscopeMagnitude_Mean`: Mean body gyroscope magnitude (frequency domain)
- `MeanFrequencyDomain_BodyGyroscopeMagnitude_StandardDeviation`: Standard deviation of body gyroscope magnitude (frequency domain)
- `MeanFrequencyDomain_BodyGyroscopeJerkMagnitude_Mean`: Mean body gyroscope jerk magnitude (frequency domain)
- `MeanFrequencyDomain_BodyGyroscopeJerkMagnitude_StandardDeviation`: Standard deviation of body gyroscope jerk magnitude (frequency domain)

## Activities
1. WALKING
2. WALKING_UPSTAIRS
3. WALKING_DOWNSTAIRS
4. SITTING
5. STANDING
6. LAYING

## Dataset Characteristics
- 180 observations (30 subjects × 6 activities)
- 68 variables (2 identifiers + 66 measurements)
- Tidy format: Each variable forms a column, each observation forms a row