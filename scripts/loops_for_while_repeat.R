>
#for loop
x_for <- 0

for(i in 1:10) {
  x_for <- x_for + 1
  print(x_for)
}

# while loop
x<-0
while(x<10){
  x<-x+1
  print(x)
}

x<-0
while(x<35){
  x<-x+4
  print(x)
}

####
#checking the volume of sphere in R using loops
sphere_volume <- function(r) {
  # Check if the radius is non-negative
  if (r < 0) {
    return("Radius cannot be negative")
  }
  
  # Initialize volume
  volume <- 0
  
  # Use while loop to calculate volume
  while (r > 0) {
    volume <- (4/3) * pi * (r ^ 3)
    r <- r - 1  # Decrease the radius by 1 unit in each iteration
  }
  
  return(volume)
}

# Test the function
radius <- 5
print(paste("Volume of the sphere with radius", radius, "is:", sphere_volume(radius)))
#####

#repeat loop

x<-0
repeat{
  x<-(x+1)
  print(x)
  if(x>=10){
    break
  }
}

#Q.1
loop.fun1 = function(n) {
  x = c(0,1,2)
  while (length(x) < n) {
    x = c(x,3)
  }
  return(x)
}

loop.fun1(6)

#Q.2
loop.fun2 = function(n) {
  x = 30
  while (x > 0) {
    x = x-n
  }
  return(x)
}

loop.fun2(7)

#Q.3
loopy=function(n){
  x = 1:(2*n)
  while(x[1] < n){
    x = x[-1]
  }
  return(x)
}

loopy(5)

#Q.4
my.list=list(a=1:3,b=2:4,c=3:5)
x=c()
for (i in 1:length(my.list)){
  x=c(x,my.list[[i]])
}
x

#Q.5
# Define a vector containing the days of the week
days <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday")

# Loop through the vector and print each day
for (day in days) {
  print(day)
}

#Q.6
# Define the statement to be displayed
name <- "Stephen, Austine"

# Initialize a counter
counter <- 0

# Use repeat loop to display the statement five times
repeat {
  # Check if the counter has reached 5
  if (counter == 10) {
    break  # Exit the loop if the counter is equal to 5
  }
  
  # Display the statement
  cat(name, "\n")
  
  # Increment the counter
  counter <- counter + 1
}




