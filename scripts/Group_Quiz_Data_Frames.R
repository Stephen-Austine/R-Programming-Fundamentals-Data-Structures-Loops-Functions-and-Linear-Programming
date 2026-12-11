# data frame
names <- c("Alex", "Lilly", "Mark", "Oliver", "Marth", "Lucas", "Caroline")
age <- c(25, 31, 23, 52, 76, 49, 26)
height <- c(177, 163, 190, 179, 163, 163, 164)
weight <- c(57, 69, 83, 75, 70, 83, 53)
sex <- c("F", "F", "M", "M", "F", "M", "F")

df <- data.frame(row.names = names, age, height, weight, sex)
df$sex<-as.factor(ifelse(df$sex=="M","F","M"))
df

working <- c("Yes", "No", "No", "Yes", "Yes", "No", "Yes")

works <- data.frame(working)
works

total <- cbind(df, works)
total

# cbind - to combine two data frames

# q2
summary(total)
dim(total)
sapply(total, class)

# q3

agey <- c(25, 31, 23, 52, 76, 49, 26)
heighty <- c(177, 163, 190, 179, 163, 163, 164)
weighty <- c(57, 69, 83, 75, 70, 83, 53)

newdf <- data.frame(agey, heighty, weighty)
newdf

ord <- order(newdf[,1])
newdf <- newdf[ord, ]
newdf

#q4

mat <- matrix(data = 1:9, nrow = 3, ncol = 3)
mat

matdf <- as.data.frame(mat)
matdf

rownames(matdf) <- c("id_1", "id_2","id_3")
colnames(matdf) <- c("variable_1", "variable_2", "variable_3")
matdf

# q5
