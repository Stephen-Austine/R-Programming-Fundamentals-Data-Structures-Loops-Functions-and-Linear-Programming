#Question 1
autodths<-c(30, 15, 183, 9, 7, 39, 28, 30, 76, 13, 21, 18, 323, 3)
autodths
mean(autodths)

#Question 2
library(wooldridge)
data(hprice1)
hprice1

prices <- names(hprice1)
print(prices)

head(hprice1)

summary(hprice1)
summary(price,hprice1)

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
