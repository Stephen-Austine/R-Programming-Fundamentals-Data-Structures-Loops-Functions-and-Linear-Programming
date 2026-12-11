#loading data onto R
#'working directory- file into which R reads and stores data' R file names should not contain spaces
#'read csv() and read table()
#'check work in working directory
getwd() #checking working directory
setwd("/Users/steveochwada/MEGAsync/SCHOOL/2. Sophomore/Statistical Computing STAT 1040")

# Load data from CSV file
data6 <- read_excel("/Users/steveochwada/MEGAsync/SCHOOL/2. Sophomore/Statistical Computing STAT 1040/rawdata.xlsx")
data6
View(data6)
#eliminating the first column
data6 <- data6[, -1] 
#adding totals column
data6$totals <- rowSums(data6[c("Spring", "Summer","Fall")])
data6

#an Object is any data structure or value that can be assigned to a variable




