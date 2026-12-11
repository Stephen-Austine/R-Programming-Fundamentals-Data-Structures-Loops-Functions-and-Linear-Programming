# R BUILD IN DATA SETS

data()

data("mtcars")
head(mtcars)
head(mtcars, 100)
?mtcars
nrow(mtcars)
ncol(mtcars)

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

head(iris, 10000)
nrow(iris)
ncol(iris)
?iris

str(iris)
summary(iris)

head(USArrests, 1000)
ncol(USArrests)
nrow(USArrests)

# getting one variable
summary(USArrests$Murder)
mean(USArrests$Murder)
boxplot(USArrests)
boxplot(USArrests$Murder)