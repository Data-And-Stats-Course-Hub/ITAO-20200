############# Before you start, run lines 1-18 of code. #############

## If foundstats is not installed on this computer yet, remove the # at the
## start of the next line and run it once (it needs an internet connection).
# install.packages("https://data-and-stats-course-hub.github.io/foundstats/foundstats_0.1.0.tar.gz", repos = NULL, type = "source")

library(foundstats)

## Read in the data.
cardio <- read.csv("https://data-and-stats-course-hub.github.io/ITAO-20200/Data/CardioFitness.csv",
                   stringsAsFactors = TRUE, fileEncoding = "UTF-8-BOM")

cardio$education <- factor(cardio$education, levels = c("High School Deg",
                          "Some College", "College Degree", "Master's Degree",
                          "PhD"))

head(cardio)
############################################################

########## Frequency Tables ##########

## Use freq_table() to find frequencies for the following variables:
## cardio$gender, cardio$education, cardio$marital_status, cardio$usage
## freq_table() shows the frequency, relative frequency, percent, and
## cumulative frequencies, plus a Total row.

## If you need assistance, go to the guide "Tabular Displays in R"
## and look at the section called Creating Frequency Tables.

## Recall that R is case sensitive. Note that all letters are lowercase.
## Put your code in the empty space below.





########## Grouped Frequency Table ##########

## Use grouped_freq_table() to make a grouped frequency table of cardio$income.
## Make each group 10,000 dollars wide by adding width = 10000.
## Each group includes its first number but not its last, so an income of
## exactly 50000 is counted in "50,000 to under 60,000".

## If you need assistance, go to the guide "Tabular Displays in R"
## and look at the section called Grouped Frequency Tables.

## Put your code in the empty space below.





########## Grouped Histogram ##########

## Use grouped_histogram() to draw a histogram of cardio$income.
## Use the same width as the grouped frequency table (width = 10000), so each
## bar matches a row of the table.
## Use this title and x-axis label:
##   main = "Annual Household Income of Treadmill Buyers"
##   xlab = "Annual household income (dollars)"

## If you need assistance, go to the guide "Making Graphs in R"
## and look at the section called Histogram.

## Put your code in the empty space below.





########## Crosstabulation Tables ##########

## Use crosstab() to create the following tables. The Sum row and column
## are the marginal totals.

## cardio$gender (rows) and cardio$education (columns);
## cardio$gender (rows) and cardio$usage (columns);
## cardio$marital_status (rows) and cardio$usage (columns);
## cardio$product (rows) and cardio$gender (columns)

## Then make the gender-by-usage table again with percent = "row".
## Each row then shows proportions OF THAT ROW (for example, of the females).

## If you need assistance, go to the guide "Tabular Displays in R"
## and look at the section called Crosstabulation Tables.

## Recall that R is case sensitive. All letters are lowercase.
## Put your code in the empty space below.





########## Descriptive Quantitative Statistics ##########

## Use describe_vars() to find the mean, median, and standard deviation
## for cardio$fitness and cardio$income. Add digits = 3 so that the output
## shows 3 decimal places.

## Hint: describe_vars() takes a data frame, so give it the two columns:
## cardio[, c("fitness", "income")]

## If you need assistance, go to the guide "Numerical Descriptive Statistics
## in R" and look at the section called Summary Command.

## Put your code in the empty space below.





########## Layered Means Tables ##########

## Use describe_by() to create the following tables. Add digits = 3.
## cardio$fitness according to levels of cardio$gender;
## cardio$fitness according to levels of cardio$education;
## cardio$fitness according to levels of cardio$usage;
## cardio$fitness according to levels of cardio$product;
## cardio$income according to levels of cardio$product

## The n column tells you how many people are in each group.

## If you need assistance, go to the guide "Numerical Descriptive Statistics
## in R" and look at the section called Descriptive Statistics for Specific
## Groups.

## Recall that R is case sensitive. All letters are lowercase.
## Put your codes in the empty space below.





## You have written all the code needed to answer the questions in ICA 1.

## OPTIONAL, BUT HIGHLY RECOMMENDED: Compile a Report.

## If you would like to compile a report that marries together your code with
## the output it generates, follow these instructions.

## 1. Under the File menu, select "Compile Report."

## 2. Choose the HTML output format for this assignment.

## 3. R may ask you to install packages; if so, click on "yes" and let it install
## the needed packages.

## 4. The report will be created after the package installation and will be
## automatically saved in the same working directory as your code file (which,
## if you followed instructions at the beginning, should be in your Project
## folder on Google Drive).
