# R Programming Fundamentals

### Data structures, loops, functions, visualization, and linear programming

An approachable collection of annotated R examples for learning the language by
reading, running, and adapting small scripts. The repository moves from basic
expressions and vectors to data frames, iteration, plots, data loading, and a
small optimization model.

- **Author:** [Stephen Austine](https://github.com/Stephen-Austine)
- **Language:** R
- **Repository:** [R-Programming-Fundamentals-Data-Structures-Loops-Functions-and-Linear-Programming](https://github.com/Stephen-Austine/R-Programming-Fundamentals-Data-Structures-Loops-Functions-and-Linear-Programming)

---

## Contents

- [About this repository](#about-this-repository)
- [What you can explore](#what-you-can-explore)
- [Repository layout](#repository-layout)
- [Script guide](#script-guide)
- [Requirements](#requirements)
- [Getting started](#getting-started)
- [Running the examples](#running-the-examples)
- [Topics in more detail](#topics-in-more-detail)
- [Included figures](#included-figures)
- [Data and file paths](#data-and-file-paths)
- [Tips for learning from the examples](#tips-for-learning-from-the-examples)
- [Known limitations](#known-limitations)
- [Contributing](#contributing)
- [Author](#author)
- [License](#license)

## About this repository

This project is a practical introduction to core R programming ideas. The
examples are kept as regular `.R` files so they can be opened in any text
editor, run from a terminal, or explored interactively in RStudio. Many scripts
print values directly to the console; others create plots or demonstrate how
to transform and inspect data.

The material is useful as a reference when practicing:

- R syntax, arithmetic, variables, and object types
- Vectors, matrices, lists, and data frames
- Indexing, filtering, sorting, and summaries
- `for`, `while`, and `repeat` loops
- Writing and calling functions
- Base R visualizations and built-in datasets
- Reading external data files
- Formulating and solving a linear program with `lpSolve`

The scripts are independent examples rather than a single application. You
can follow them in sequence, or jump directly to a topic that interests you.

## What you can explore

### Language basics

Start with arithmetic, variable binding, logical and character values, and
common operations on vectors. The introductory examples also demonstrate
sequences, matrices, and the inspection of object properties.

### Data structures and summaries

See how vectors become columns in a data frame, how factors represent
categories, and how to inspect dimensions, names, and column types. Examples
also use row and column summaries, frequency tables, sorting, and filtering.

### Repetition and reusable code

Compare `for`, `while`, and `repeat` loops, including stopping a loop with
`break`. Function examples show how to accept an input, perform a calculation,
and return a result.

### Datasets and visual exploration

Explore familiar datasets such as `mtcars`, `iris`, and `USArrests`. Examples
use summaries, scatterplot matrices, conditional plots, and boxplots to make
patterns easier to see.

### Optimization

The linear-programming example defines an objective, a constraint matrix,
constraint directions, and right-hand-side values, then solves the model with
`lpSolve`.

## Repository layout

```text
.
├── README.md
├── install_packages.R
├── data/
│   └── README.md
├── images/
│   ├── bar_graph_of_integers.png
│   ├── mtcars_coplot_mpg_vs_disp_by_cylinders.png
│   ├── mtcars_pairs_plot.png
│   └── usarrests_boxplot.png
└── scripts/
    ├── R_programming_Tutorial.R
    ├── loops_for_while_repeat.R
    ├── loops_week6_for_while_repeat.R
    ├── data_frames_and_tables_notes.R
    ├── data_frame_exercise_employees_and_shopping.R
    ├── builtin_datasets_exploration.R
    ├── linear_programming_lpSolve.R
    ├── loading_data_from_excel.R
    └── additional focused R examples
```

The `scripts/` directory contains the runnable examples. The `images/`
directory contains the figures shown in this document. The `data/` directory
is reserved for external input files; large input files are not included.

## Script guide

| Area | Useful starting point | What it demonstrates |
|---|---|---|
| R fundamentals | `scripts/R_programming_Tutorial.R` | Expressions, variables, values, vectors, matrices, and data frames |
| Loops and functions | `scripts/loops_for_while_repeat.R` | Three loop forms, a function, and list iteration |
| Additional loop patterns | `scripts/loops_week6_for_while_repeat.R` | More examples of repeated operations |
| Data frames | `scripts/data_frames_and_tables_notes.R` | Creating tables, factors, type inspection, and conversion |
| Data-frame operations | `scripts/data_frame_exercise_employees_and_shopping.R` | Combining columns, sorting, filtering, and summaries |
| Built-in datasets | `scripts/builtin_datasets_exploration.R` | Inspecting and plotting `mtcars`, `iris`, and `USArrests` |
| Linear programming | `scripts/linear_programming_lpSolve.R` | Solving a two-variable optimization model |
| Excel input | `scripts/loading_data_from_excel.R` | Reading a spreadsheet and calculating row totals |

Other focused examples in `scripts/` cover plotting, data loading, vectors,
and additional data-frame operations. Their descriptive filenames are retained
in the project.

## Requirements

- R 4.2 or newer is recommended.
- RStudio is optional; the scripts also run in a terminal R session.
- The package installer in this repository installs the following CRAN
  packages when they are missing:
  - `MASS`
  - `dplyr`
  - `ggplot2`
  - `lpSolve`
  - `readr`
  - `wooldridge`
- The spreadsheet example uses `readxl`. Install it separately if you want to
  run that example:

```r
install.packages("readxl")
```

Most examples use base R or one package directly. You do not need to install
every package to run every script.

## Getting started

### 1. Get the project

Clone the repository:

```sh
git clone https://github.com/Stephen-Austine/R-Programming-Fundamentals-Data-Structures-Loops-Functions-and-Linear-Programming.git
cd R-Programming-Fundamentals-Data-Structures-Loops-Functions-and-Linear-Programming
```

Alternatively, download the repository archive from GitHub and open the
extracted folder.

### 2. Install the packages

In an R session started from the project directory, run:

```r
source("install_packages.R")
```

The installer checks which listed packages are missing before installing
anything. To install a package manually, use `install.packages("package_name")`.

### 3. Run a script

For example, to run the built-in dataset exploration:

```r
source("scripts/builtin_datasets_exploration.R")
```

You can also open a script in RStudio and execute individual lines or
selections. Running examples interactively makes it easy to inspect objects
between operations.

## Running the examples

Run one script at a time. Scripts may create objects with common names, so
running several in the same R session can replace earlier objects. Start with
a clean session when you want to reproduce an example from the beginning.

Useful ways to explore an example include:

```r
# Display the current working directory
getwd()

# List the objects currently in the session
ls()

# Inspect the first rows and the structure of a data frame
head(mtcars)
str(mtcars)

# Summarize each column
summary(mtcars)
```

To run a script from the terminal without opening an interactive session:

```sh
Rscript scripts/builtin_datasets_exploration.R
```

Some scripts create plots in an interactive graphics window. When running
from a non-interactive environment, save a plot explicitly if you need an
image file. For example:

```r
png("my-plot.png", width = 900, height = 650)
plot(mtcars$wt, mtcars$mpg,
     xlab = "Weight",
     ylab = "Miles per gallon",
     main = "Fuel economy and vehicle weight")
dev.off()
```

## Topics in more detail

### Values, variables, and expressions

R can be used as a calculator. Expressions such as `3 * 4`, `7 / 2`, and
`2^5` return values. Assign results to names with `<-`:

```r
unit_price <- 12
quantity <- 4
total <- unit_price * quantity
total
```

Common atomic values include numeric, character, and logical values. Use
functions such as `class()`, `typeof()`, `is.numeric()`, and `is.character()`
to inspect values and their properties.

### Vectors and indexing

Vectors hold values of the same basic type. Use `c()` to combine values and
`seq()` or `:` to generate sequences:

```r
scores <- c(85, 92, 78, 88)
sequence <- seq(from = 2, to = 20, by = 2)

scores[1]                 # First value
scores[scores >= 85]      # Values meeting a condition
mean(scores)              # A common summary
```

R indexing starts at 1. A logical condition can select, compare, or filter
values. When combining vectors in a data frame, make sure their lengths are
compatible.

### Matrices and lists

Matrices store values in rows and columns and contain a single underlying
type. Lists can hold different kinds of objects, including vectors, matrices,
and data frames:

```r
measurements <- matrix(1:12, nrow = 3, ncol = 4)
profile <- list(name = "Example", scores = c(8, 9, 10))

measurements[1, 2]
profile$name
profile[["scores"]]
```

Use `str()` to inspect nested or complex objects.

### Data frames

A data frame is a rectangular table whose columns can have different types.
Create one by combining same-length vectors:

```r
people <- data.frame(
  name = c("Alex", "Lily", "Mark"),
  age = c(25, 31, 23),
  active = c(TRUE, FALSE, TRUE)
)

dim(people)
names(people)
sapply(people, class)
people[people$age >= 25, ]
```

The examples also demonstrate converting matrices and built-in tables to data
frames, adding columns with `cbind()`, binding rows with `rbind()`, sorting
with `order()`, and computing totals with `rowSums()` and `colSums()`.

### Factors and frequency tables

Factors are used for categorical data. `table()` counts occurrences of
categories, while `as.factor()` converts a vector into a factor:

```r
responses <- factor(c("yes", "no", "yes", "yes"))
table(responses)
```

### Loops and functions

Use a `for` loop when iterating over a known sequence, a `while` loop when
repeating until a condition changes, and a `repeat` loop when the loop body
contains an explicit stopping condition:

```r
for (value in 1:3) {
  print(value)
}

counter <- 1
while (counter <= 3) {
  print(counter)
  counter <- counter + 1
}
```

Functions package operations into reusable units. A simple function takes
arguments and returns a calculated value:

```r
circle_area <- function(radius) {
  pi * radius^2
}

circle_area(3)
```

### Built-in datasets and plots

R includes datasets that can be inspected without downloading files. The
repository explores `mtcars`, `iris`, and `USArrests` with functions such as
`head()`, `summary()`, `pairs()`, `coplot()`, and `boxplot()`.

For example:

```r
pairs(mtcars)
boxplot(USArrests)
```

### Loading and transforming data

The examples show common steps for working with external files: checking the
working directory, reading a file, inspecting the imported data, selecting
columns, and adding derived values. File paths need to match your own
environment; see [Data and file paths](#data-and-file-paths).

### Linear programming

The `lpSolve` example specifies an objective coefficient vector, a constraint
matrix, relation directions, and a right-hand-side vector. It then asks
`lp()` to maximize the objective and prints the solution and objective value.
Edit those inputs to try other small linear programs.

## Included figures

The following plot images are stored in `images/` and can be viewed without
running R:

### Scatterplot matrix for `mtcars`

![Scatterplot matrix showing relationships among the mtcars variables](images/mtcars_pairs_plot.png)

### Fuel economy and displacement by cylinder count

![Conditional plot of miles per gallon against displacement by cylinder count](images/mtcars_coplot_mpg_vs_disp_by_cylinders.png)

### `USArrests` boxplot

![Boxplot of variables in the USArrests dataset](images/usarrests_boxplot.png)

### Integer-vector bar plot

![Bar plot of five integer values](images/bar_graph_of_integers.png)

## Data and file paths

The built-in datasets used in the examples ship with R or with their
corresponding package. The repository does not include every external input
file. In particular, the spreadsheet example expects a local `rawdata.xlsx`
file.

Before reading an external file:

1. Put the file in a location you can access.
2. Check the current directory with `getwd()`.
3. Use a relative path from the project directory when practical.
4. Update the path in the script to match your file.
5. Confirm the file exists before reading it.

For example, if you place the spreadsheet in `data/`, use a path such as:

```r
spreadsheet_path <- "data/rawdata.xlsx"
```

Avoid relying on machine-specific absolute paths. Relative paths make scripts
easier to run on another computer.

## Tips for learning from the examples

- Read a few lines, predict what they will do, and then run them.
- Use `?mean` or `help("mean")` to read R's built-in help.
- Inspect intermediate objects with `print()`, `str()`, `head()`, and
  `summary()`.
- Change one input at a time and compare the output.
- Use meaningful object names when adapting an example.
- Add comments to explain intent or non-obvious decisions.
- Save a copy before making larger experimental changes.
- When a result is surprising, check the object's type, dimensions, and
  missing values before changing the calculation.

## Known limitations

- Some examples expect files that are not included, including `rawdata.xlsx`.
- File locations in the data-loading example may need to be updated for your
  machine.
- The Excel example requires the `readxl` package.
- A bar-plot variant whose filename refers to an external data source currently
  uses fixed sample values; it does not fetch live data.
- The examples are intended to be read and adapted. Review inputs and outputs
  before using any calculation in a production workflow.

## Contributing

Improvements that make the examples clearer and easier to reproduce are
welcome. Before sharing a change, consider checking that:

1. The script runs from the project root.
2. Required packages and input files are documented.
3. The output or plot is described accurately.
4. Existing examples remain easy to follow.

## Author

Created and maintained by **Stephen Austine**.

- GitHub: [@Stephen-Austine](https://github.com/Stephen-Austine)
- Project: [R Programming Fundamentals](https://github.com/Stephen-Austine/R-Programming-Fundamentals-Data-Structures-Loops-Functions-and-Linear-Programming)

If you find the repository helpful, please consider starring it and referencing
this repository when you reuse or share the code. These are appreciated
courtesies, not additional conditions of the MIT License; the permissions and
requirements below govern reuse.

## License

Copyright (c) 2026 Stephen Austine

This project is licensed under the MIT License. You may use, copy, modify,
merge, publish, distribute, sublicense, and/or sell copies of the software,
subject to the conditions in the license text below. The MIT License requires
including the copyright and permission notice with substantial portions of the
software; it does not require starring the repository.

### MIT License

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
