# loops are programming instructions that are repeated until a 
# certain condition is met

# ie - while, for, repeat

# using for loops
# for specifies a collection of options

x_for <- 0

for(i in 1:10) {
  x_for <- x_for + 1
  print(x_for)
  
}


for(i in 1:25) {
  print(i)
}

# Print month numbers with context
for (month in 1:5) {
  print(paste("Month:", month))
}



x_while <- 0
while(x_while < 10) {
  x_while <- x_while + 1
  print(x_while)
}

pro <- 0
while(pro < 20) {
  pro <- pro + 3
  print(pro)
}


x_repeat <- 0
repeat{
  x_repeat <- x_repeat + 1
  print(x_repeat)
  
  if(x_repeat >= 10) {
    break
  }
}

