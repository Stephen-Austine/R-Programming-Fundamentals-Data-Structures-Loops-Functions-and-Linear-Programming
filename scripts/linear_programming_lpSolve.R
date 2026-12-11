# Install lpSolve package if not already installed
if(!require(lpSolve)) {
  install.packages("lpSolve")
  library(lpSolve)
}

# Define the coefficients of the objective function
objective_coefficients <- c(3, 2)

# Define the constraint matrix
constraint_matrix <- matrix(c(2, 1,
                              1, 2), nrow = 2, byrow = TRUE)

# Define the right-hand side of the constraints
rhs <- c(9, 9)

# Define the direction of the constraints
constraints_direction <- c("<=", ">=")

# Solve the linear programming problem
solution <- lp("max", 
               objective_coefficients, 
               constraint_matrix, 
               constraints_direction, 
               rhs, 
               compute.sens = TRUE)

# Print the solution
print(solution)

# Print the optimal values of the decision variables
print(paste("Optimal value of x:", solution$solution[1]))
print(paste("Optimal value of y:", solution$solution[2]))

# Print the optimal value of the objective function
print(paste("Optimal value of Z:", solution$objval))
