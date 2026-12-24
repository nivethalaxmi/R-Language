# Creating variables
name <- "Nivetha"
age <- 22
mark <- 85.5
is_pass <- TRUE

# Printing variables
print(name)
print(age)
print(mark)
print(is_pass)

# Numeric
a <- 10.5
print(a)
print(class(a))

# Integer
b <- 10L
print(b)
print(class(b))

# Character
name <- "Nivetha"
print(name)
print(class(name))

# Logical
result <- TRUE
print(result)
print(class(result))

# Complex
c <- 2+3i
print(c)
print(class(c))


a <- 10
b <- 5

# Arithmetic operators
print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a %% b)

# Comparison operators
print(a > b)
print(a < b)
print(a == b)
print(a != b)

# Logical operators
print(TRUE & FALSE)
print(TRUE | FALSE)
print(!TRUE)



age <- 20

if (age >= 18) {
  print("Eligible to vote")
} else {
  print("Not eligible to vote")
}





mark <- 85

if (mark >= 90) {
  print("Grade A")
} else if (mark >= 75) {
  print("Grade B")
} else if (mark >= 50) {
  print("Grade C")
} else {
  print("Fail")
}


for (i in 1:5) {
  print(i)
}
i <- 1

while (i <= 5) {
  print(i)
  i <- i + 1
}

i <- 1

repeat {
  print(i)
  i <- i + 1
  
  if (i > 5) {
    break
  }
}

greet <- function() {
  print("Welcome to R Programming")
}

greet()
add <- function(a, b) {
  result <- a + b
  return(result)
}

print(add(10, 20))


check_number <- function(num) {
  
  if (num %% 2 == 0) {
    print("Even Number")
  } else {
    print("Odd Number")
  }
  
}

check_number(10)
check_number(7)

install.packages("ggplot2")
library(ggplot2)
installed.packages()
library(stats)

numbers <- c(10, 20, 30, 40, 50)

print(mean(numbers))
print(median(numbers))
print(sd(numbers))

numbers <- c(10, 20, 30, 40, 50)

print(sum(numbers))
print(mean(numbers))
print(max(numbers))
print(min(numbers))
print(length(numbers))
print(sort(numbers))

name <- "Nivetha"

print(nchar(name))
print(toupper(name))
print(tolower(name))

# Load required package
library(datasets)

# Load dataset
data(airquality)

# Store dataset
df <- airquality

# Display first 6 rows
head(df)

# Display dataset structure
str(df)

# Display summary
summary(df)


# Check missing values
colSums(is.na(df))

# Check total missing values
sum(is.na(df))

# Remove rows with missing values
df <- na.omit(df)

# Check missing values again
colSums(is.na(df))

# Check duplicate rows
sum(duplicated(df))

# Remove duplicate rows
df <- df[!duplicated(df), ]

# Display cleaned dataset
head(df)

# Check final dataset
dim(df)

# Scatter plot
plot(df$Temp, df$Ozone,
     main = "Temperature vs Ozone",
     xlab = "Temperature",
     ylab = "Ozone Level",
     pch = 19)

# Histogram
hist(df$Ozone,
     main = "Ozone Distribution",
     xlab = "Ozone Level")
# Select required columns
data <- df[, c("Solar.R", "Wind", "Temp", "Ozone")]

# Display selected data
head(data)

# Set random seed
set.seed(123)

# Create random row numbers
index <- sample(1:nrow(data),
                0.8 * nrow(data))

# Training data
train_data <- data[index, ]

# Testing data
test_data <- data[-index, ]

# Display dimensions
print(dim(train_data))
print(dim(test_data))

# Train linear regression model
model <- lm(Ozone ~ Solar.R + Wind + Temp,
            data = train_data)

# Display model summary
summary(model)















# Predict ozone values
predictions <- predict(model,
                       newdata = test_data)

# Display predictions
print(predictions)

# Compare actual and predicted values
result <- data.frame(
  Actual = test_data$Ozone,
  Predicted = predictions
)

print(result)
# Mean Absolute Error
mae <- mean(abs(test_data$Ozone - predictions))

# Root Mean Squared Error
rmse <- sqrt(mean((test_data$Ozone - predictions)^2))

# R-squared
actual <- test_data$Ozone

r2 <- 1 - sum((actual - predictions)^2) /
  sum((actual - mean(actual))^2)

# Display results
cat("MAE:", mae, "\n")
cat("RMSE:", rmse, "\n")
cat("R-squared:", r2, "\n")
# Plot actual vs predicted
plot(actual, predictions,
     main = "Actual vs Predicted Ozone",
     xlab = "Actual Ozone",
     ylab = "Predicted Ozone",
     pch = 19)

# Add reference line
abline(0, 1, col = "red", lwd = 2)
# New input data
new_data <- data.frame(
  Solar.R = 150,
  Wind = 10,
  Temp = 80
)

# Predict new ozone level
new_prediction <- predict(model,
                          newdata = new_data)

# Display prediction
cat("Predicted Ozone Level:",
    new_prediction)




























