# R CALCULATOR
# addition
5+3

# 'subraction'
7-3
print(1,3)
#multiplication'
3*3
#division
7/3
#exponentiation
2^4
#modulus
7%%4
# the hashtag is used for commenting.
3+2-5

#BASIC ARITHMETIC FUNCTIONS
log10(2) #log of 2 to base 10
log10(10)
log5(2)
log2(5)
tan(45)
sin(24)

#assigning values to variables
#price of a book =300
book_price<-300
book_price
car_price<-1000
car_price
sugar_price<-10
tea_price<-20
tea_leaves<-200
car_price
sugar_price
tea_price
tea_leaves
book_price*200

#listing itemns

#height of students
#mean height
height<-1.5
#mean weight
weight<-60
#creating lists
ls()
ls()

#Basic data types
#1. numeric
#2. logic
#3. character

#1. numeric
my_age<-43

#2. character(created using single or double quotes('' or ""))
my_name<-'Stephanos'

#3. logical objects
#true/false

"my name is Stephanos"
class(my_age)
class(my_name)

#Vectors
is.numeric(my_age)
is.numeric(my_name)
#to change the type of a variable to another use the function as. function(eg as.numeric(), as.character(), as.logical())
as.character(my_age)
#A vector is a combination of multiple value(numeric,logical (and character) in the same object
#creating a vector: a vector is created using the function: c() (for concatenate) as follows; Jane->27, Mary->26,John->32,Goerge->25.
friends_ages<-c(27,26,32,25)
friends<-c('Jane','Mary','John','Goerge')
friends
married<-c(TRUE, TRUE, FALSE, FALSE)
seq()
seq(-5, 5, b=2)->s3
s3
seq(-5, 5, by=.2)
seq(-10,10, by=.8)

seq(length=51, from=-5, by=.2)

#Use seq to make a vector of 100 values starting at 2 and increasing by 3 each time
seq(length=100, from=2, by=3)
seq(length=50, from=10, by=5)
#create a sequence of multiples of 5 up to 100
seq(length=100,from=5, by=5)

#MATRICES: we use c bind() or r bind()
#Numeric vectors
col1<-c(5, 6, 7, 8, 9)
col2<-c(2, 4, 5, 9, 8)
col3<-c(7, 3, 4, 8, 7)
data1<-cbind(col1, col2, col3) #cbind combines the objects in the columns on top rbind combines the objects in the rows on top.
data1
data2<-rbind(col1, col2, col3)
data2

col1 <- c(5, 6, 7, 8, 9)
col2 <- c(2, 4, 5, 9, 8)
col3 <- c(7, 3, 4, 8, 7)

data1 <- cbind(row1 = col1, row2 = col2, row3 = col3)

rownames(data1) <- paste("row", 1:5, sep = " ")
colnames(data1) <- c("col1", "col2", "col3")


print(data1)

t(data1)

#DATA2
col4 <- c(1, 2, 3, 4)
col5 <- c(6, 7, 8, 9)
col6 <- c(10, 11, 12, 13)
col7 <- c(0, 0, 1, 2)
data2 <- cbind(col4, col5, col6, col7)
rownames(data2) <- paste("row", 1:4, sep = " ")
colnames(data2) <- c("col4", "col5", "col6", "col7")
print(data2)

# CALCULATION ON MATRICES
(data1)*2
data1*2

log2(data1)

#getting the total of each row/columns
rowSums(data1)
colSums(data1)

rowSums(data2)
colSums(data2)

#Mean of each row/columns
rowMeans(data1)
colMeans(data1)

#Apply any statistical function eg mean,mode,std,quartile etc
# we use apply(x,MARGIN,FUN) Where x- your data, Margin-possible values are 1 for rows and 2 for columns, FUN-The function to apply on rows and columns

apply(array, margin, ...)
apply(data1,1, mean)#rows
apply(data1,2, mean)#columns

#FACTORS
#Factor variables represent categories or groups in your data. The function factor() can be used to create a factor variable.
#create a factor
friend_groups<-factor(c(1,2,2,1,19,6))
friend_groups

friend1<-factor(c(0,1,2,1,2,3,3,3))
friend1
#categories are called factor levels

#is.factor is used when checking if a variable is a factor
is.factor(friend1)
is.factor(data1)

#as.factor is used when converting a variable to a factor
as.factor(data2)

#SUMMARY
#If you want to know the number in each levels use the function summary()
summary(data2)

#applying table() and tappy()
categories<-c('A', 'A', 'A', 'A', 'B', 'B', 'B', 'B')
categories_tablet<-table(categories)
categories_tablet

#DATAFRAMES
#a data frame is a data structure that organizes data into a 2-dimensional table of rows and columns. Rows are characters while columns are variables.
friend_groups
friends
friends_ages
friend_houses<-c(1,16,28,12)
friend_cars<-c('audi', 'mercedes','toyota','mercedes')
data3<-data.frame(friends,friends_ages,friend_houses,friend_cars)
data3

sex<-as.factor(c("F","F","M","M"))
sex
data3<-data.frame(friends,friends_ages,friend_houses,friend_cars,sex)
data3<-data.frame(row.names=friends,friends_ages,friend_houses,friend_cars,sex)
data3

sapply(data3,class) #using sapply
str(data3)
working<-c("Yes","No","Yes","No")
data3<-data.frame(row.names=friends,friends_ages,friend_houses,friend_cars,sex,working)
data3
names<-c("Maria","Titus")
status<-c("Married","Single")
data4<-data.frame(row.names = names,status)

data5<-cbind(data3,data4)
data5

summary(data5) #gives the summary of all things

#subset
names1<-c('Ann', 'Mary', 'James', 'Jerome')
age1<-c(27,26,29,30)
height1<-c(180,170,162,134)
data.frame(names1,age1,height1)
db<-data.frame(names1,age1,height1)
db
sa<-subset(db,age1>=30)
sa
sa1<-db$age1
sa1

#R built-in dataset
data()

#loading a built-in R dataset
data("mtcars")
head(mtcars,10)
?mtcars # description
nrow(mtcars)
ncol(mtcars)

head(iris)
nrow(iris)
ncol(iris)
?iris

str(iris)
str(mtcars)

#getting summary
require(graphics)
pairs(mtcars, main = "mtcars data", gap = 1/4)
coplot(mpg ~ disp | as.factor(cyl), data = mtcars,
       panel = panel.smooth, rows = 1)
## possibly more meaningful, e.g., for summary() or bivariate plots:
mtcars2 <- within(mtcars, {
  vs <- factor(vs, labels = c("V", "S"))
  am <- factor(am, labels = c("automatic", "manual"))
  cyl  <- ordered(cyl)
  gear <- ordered(gear)
  carb <- ordered(carb)
})

summary(mtcars2)

summary(iris)#gives a summary of each variable
summary(mtcars)
#Standard deviation is the same as standard error

head(USArrests,50)
summary(USArrests$Murder)#summary for murder alone

mean(USArrests$Murder)#mean for murder alone
mean(USArrests$Rape)#mean for Rape alone
boxplot(USArrests)#boxplot for USArrests

#a loop is programming instruction that repeats until a specific condition is met.
#examples, for loop, while loop, and repeat loop
#for specifies a collection of objects


