# q1 - a

autodths <- c( 30, 15, 183, 9, 7, 39, 28, 30, 76, 13, 21, 18, 323, 3)
autodths

# q1 - b

mean(autodths)

# q2

#install.packages("wooldridge")
#install.packages("dplyr")
#install.packages("ggplot2")

# q2 - a

library(wooldridge)
data("hprice1")

# q2 - b

names(hprice1)

# q2 - c

head(hprice1)

# q2 - d

summary(hprice1)

# q2 - e
# one variable is price

summary(hprice1$price)

# q3

library(datasets)
org <- data("swiss")
org

df <- swiss[c(1, 2, 3, 10, 11, 12, 13), c("Examination", "Education", "Infant.Mortality")]
df

# q3 - a

swiss$Infant.Mortality[swiss$Infant.Mortality == NA] <- 22.4

# q3 - b
swiss_total <- rbind(swiss, data.frame(Fertility="Total", t(colSums(swiss[, -1]))))
swiss_total

# q3 - c

library(dplyr)

swiss_subset <- swiss_subset %>%
  mutate(Examination_prop = Examination / sum(Examination))

