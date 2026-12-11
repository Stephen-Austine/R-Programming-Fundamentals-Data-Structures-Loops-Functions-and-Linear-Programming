names<-c('Alex','Lily','Mark','Oliver','Marth','Lucas','Carroline')
Ages<-c(25,31,23,52,76,49,26)
height<-c(177,163,190,179,163,163,164)
weight<-c(57,69,83,75,70,83,53)
sex<-as.factor(c('F','F','M','M','F','M','F'))
data.frame(row.names = names, Ages, height, weight, sex)
data<-data.frame(row.names = names, Ages, height, weight, sex)

data$sex <- as.factor(ifelse(data$sex == 'M', 'F', 'M'))
data

working<-c('yes','no','no','yes','yes','no','yes')
data.frame(working)
data1<-data.frame(working)
employees<-cbind(data,data1)
employees

dim(employees)
class(employees)
sapply(employees,class)

# Step 1: Creating three vectors
place <- c('shop', 'super-market', 'mall')
product <- c("apple", "banana", "orange")
price <- c(10, 50, 30)

data3 <- data.frame(Column1 = place, Column2 = product, Column3 = price)
data3
data3 <- data3[order(data3$Column1), ]
print(data3)

#4
# Create a matrix
my_matrix <- matrix(data = 8:16, nrow = 3, ncol = 3)

# Set row names
rownames(my_matrix) <- c("id_1", "id_2", "id_3")

# Set column names
colnames(my_matrix) <- c("variable_1", "variable_2", "variable_3")

# Print the matrix with updated row and column names
print(my_matrix)

#5
VADeaths
is.data.frame(VADeaths)

op <- as.data.frame(VADeaths)
op
is.data.frame(op)
Total1<-rowSums(op)
Total1
op1<-cbind(op,Total1)
op1

#6
state.x77
state7<-as.data.frame(state.x77)
is.data.frame(state7)
state7one<-subset(state7,Income<=4290)
state7one

# Get the name of the state with the highest income
state8<- which.max(state7$Income)
hincome <- rownames(state7)[state8]
hincome

library(MASS)

swiss

#7
#Question 3
head(swiss,14)
swiss1 <- swiss[c(1:3, 10:13), c("Examination", "Education", "Infant.Mortality")]
swiss1
swiss1[swiss1$Infant.Mortality==max(swiss1$Infant.Mortality),"Infant.Mortality"] <- NA
swiss1

Sum <- colSums(swiss1, na.rm = TRUE)

swiss1 <- rbind(swiss1, Sum)

rownames(swiss1)[nrow(swiss1)] <- "Total"
swiss1

swiss1$Proportion_Examination <- swiss1$Proportion_Examination <- swiss1$Examination / swiss1$Examination["Total"]

swiss1

#8
# Load necessary datasets
data(state)

# Create data frame
state_df <- data.frame(
  Abbreviation = state.abb,
  Area = state.area,
  Division = state.division,
  Name = state.name,
  Region = state.region,
  row.names = state.name  # Set row names to state names
)

# Print the resulting data frame
state_df
