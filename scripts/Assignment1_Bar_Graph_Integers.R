# Choose a programming language. (let us use R)
# 1. Implement a data structure using the language. Eg array or list of integers eg 10 or 20.
# 2. using the (1) plot a bar graph. (Don't use SPSS). 

# Vector of integers
nbs <- c(10, 20, 15, 25, 30)

# labels for each
labs <- c("A", "B", "C", "D", "E")

# Bar graph
barplot(nbs,
        names.arg = labs,
        col = "skyblue",
        main = "Bar Graph of Integers",
        xlab = "Categories",
        ylab = "Values")

