# the function table is mainly used to construct a frequency table

scores <- c(85, 92, 78, 14, 21, 9)
subjects <- c("Math", "English", "Sci", "English", "Math", "English")

# dataframe can be created using the function data.frame()

name <- c("geo", "hash", "linux")
age <- c(12, 23, 45)
weight <- c(200, 120, 120)
height <- c(1, 2, 1)

data1 <- data.frame(name,age,weight,height)
data1


sex <- as.factor(c("M","F"))
sex

data1 <- data.frame(row.names=name,age,weight,height)
data1

sapply(data1, class)
str(data1)

working <- c("yes", "no", "yes")
data1 <- data.frame(row.names=name,age,weight,height,working)
data1

data1 <- cbind(data1)
data1

as.data.frame(matrix(1:9, nrow=3))

cars <- data.frame(model = c("Toyota", "Hyundai"), price = 10000, 20000)
cars
attach(cars)
mean(price)

x <- c(1, 2, 3, 4, 5)
x
df <- as.data.frame(x)
df