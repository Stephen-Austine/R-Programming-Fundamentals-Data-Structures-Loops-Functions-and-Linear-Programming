#QUIZ 1

loop.fun1 = function(n) {
  x = c(0,1,2)
  while (length(x) < n) {
    x = c(x,3)
  }
  return(x)
}

loop.fun1(6)


# QUIZ 2

loop.fun2 = function(n) {
  x = 30
  while (x > 0) {
    x = x-n
  }
  return(x)
}

loop.fun2(7)

# QUIZ 3

loopy=function(n){
  x = 1:(2*n)
  while(x[1] < n){
    x = x[-1]
  }
  return(x)
}

loopy(5)



# QUIZ 4

my.list=list(a=1:3,b=2:4,c=3:5)
x=c()
for (i in 1:length(my.list)){
  x=c(x,my.list[[i]])
}

x

# QUIZ 5

day <- c("Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday")

# Iterate through the days and print their names
for (no_days in 0:6) {
  print(day[no_days + 1])
}


# QUIZ 6

count <- 1

repeat {
  cat("This statement is repeated for the", count, "time.\n")
  count <- count + 1
  if (count > 5) {
    break
  }
}


install.packages("tidyverse")

library(ggplot2)
library(readr)

