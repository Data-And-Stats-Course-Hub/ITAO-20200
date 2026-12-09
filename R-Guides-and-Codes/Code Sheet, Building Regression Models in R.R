################################################################################
#### Multiple Regression                                                    ####
#### ITAO 20200: Foundations of Statistics                                  ####
####                                                                        ####
#### Code sheet to go with the "Multiple Regression in R" worksheet. Run    ####
#### the lines in order from top to bottom. Each Step matches a question    ####
#### in the worksheet.                                                      ####
####                                                                        ####
#### Example: predicting a car's value score (ValueScore) from its cost per ####
#### mile, road-test score, predicted reliability, and size.               ####
################################################################################


#===============================================================================
# One-time setup: the olsrr package
#===============================================================================
# The regression output below needs the olsrr package. It is ALREADY installed
# on the classroom computers, so you do not need to do anything there.
#
# On your OWN computer, run the install line ONCE. Remove the # at the start of
# the line, run it, then put the # back (a package only needs to be installed
# once per machine, but it must be loaded with library() every session).

# install.packages("olsrr")


#===============================================================================
# Loading the course functions (run these lines first)
#===============================================================================
# IMPORTANT: run these three lines BEFORE any of the Steps below (an internet
# connection is required). They load:
#   1. library(olsrr)        the olsrr package, which includes ols_vif_tol()
#   2. source(cor_matrix)    the course function cor_matrix()
#   3. source(ols_regress_mod) the course function ols_regress_mod()
# If you skip them, R will say: could not find function "...".

library(olsrr)

source("https://data-and-stats-course-hub.github.io/ITAO-20200/R-Guides-and-Codes/cor_matrix.R")

source("https://data-and-stats-course-hub.github.io/ITAO-20200/R-Guides-and-Codes/ols_regress_mod.R")


#===============================================================================
# Importing the data set
#===============================================================================
CarValues <- read.csv("https://mendoza-stats.s3.amazonaws.com/carvalues.csv")
head(CarValues, n = 5)   # first 5 rows
tail(CarValues, n = 5)   # last 5 rows


#===============================================================================
# Some Basic Descriptive Statistics (base R, no packages needed)
#===============================================================================
sapply(CarValues[, c("ValueScore", "CostPerMile",     # the variables we want
                     "RoadTestScore", "PredictedReliability",  # to describe
                     "Price")],
       function(x) c(n = length(x),         # sample size
                     mean = mean(x),        # sample mean
                     sd = sd(x),            # sample standard deviation
                     min = min(x),          # minimum
                     max = max(x)))         # maximum

table(CarValues$Size)   # number of cars of each size


#===============================================================================
# Step 1 (Question 1): Correlation and Test for Correlation
#===============================================================================
# cor_matrix() prints the correlation matrix, the sample size, and the p-values
# for H0: rho = 0 for every pair of variables.

cor_matrix(CarValues[, c("ValueScore", "CostPerMile", "RoadTestScore",
                         "PredictedReliability")])


#===============================================================================
# Step 2 (Question 2): Multiple Regression, Model 1
# ValueScore predicted from CostPerMile, RoadTestScore, and PredictedReliability
#===============================================================================

# Fit the regression model and save it in an object
ValueScore_Model_1 <- lm(ValueScore ~ CostPerMile + RoadTestScore +  # y ~ x1 + x2 + x3
                           PredictedReliability,
                         data = CarValues)                           # Name of the dataset

# Model Summary, ANOVA table, and Parameter Estimates
ols_regress_mod(ValueScore_Model_1)

# Collinearity Diagnostics: VIF and Tolerance for each predictor
ols_vif_tol(ValueScore_Model_1)

# Check your answers to Question 2(i): predicted value scores and residuals for
# three cars. data.frame() builds a small table of the cars' x values;
# predict() plugs them into the saved model.
Three_Cars <- data.frame(Car = c("Toyota Corolla (base)", "Honda Accord LX-P",
                                 "Lexus ES 350"),
                         CostPerMile          = c(0.44, 0.56, 0.77),
                         RoadTestScore        = c(70, 80, 91),
                         PredictedReliability = c(4, 4, 5),
                         Actual               = c(1.99, 1.62, 1.45))

Three_Cars$Predicted <- predict(ValueScore_Model_1, newdata = Three_Cars)
Three_Cars$Residual  <- Three_Cars$Actual - Three_Cars$Predicted   # actual - predicted
Three_Cars


#===============================================================================
# Step 3 (Question 3): Multiple Regression, Model 2
# Add FamilySedan and UpscaleSedan to Model 1
#===============================================================================

# Fit the regression model and save it in an object
ValueScore_Model_2 <- lm(ValueScore ~ CostPerMile + RoadTestScore +
                           PredictedReliability + FamilySedan + UpscaleSedan,
                         data = CarValues)

# Model Summary, ANOVA table, and Parameter Estimates
ols_regress_mod(ValueScore_Model_2)

# Collinearity Diagnostics
ols_vif_tol(ValueScore_Model_2)


#===============================================================================
# Step 4 (Question 4): Price predicted from FamilySedan and UpscaleSedan
#===============================================================================

# Fit the regression model and save it in an object
Price_Model_1 <- lm(Price ~ FamilySedan + UpscaleSedan, data = CarValues)

# Model Summary, ANOVA table, and Parameter Estimates
ols_regress_mod(Price_Model_1)

# Check your answers to Question 4: the average price of each size of car.
# Compare these with the intercept and the slopes in the output above.
by(CarValues$Price, CarValues$Size, mean)


#===============================================================================
# Step 5 (Question 5): ValueScore predicted from car size and reliability
#===============================================================================

# Model 3: without interaction terms
ValueScore_Model_3 <- lm(ValueScore ~ FamilySedan + UpscaleSedan +
                           PredictedReliability, data = CarValues)

ols_regress_mod(ValueScore_Model_3)

# Model 4: with interaction terms. The * adds FamilySedan, UpscaleSedan,
# PredictedReliability, AND the two interactions
# FamilySedan:PredictedReliability and UpscaleSedan:PredictedReliability
ValueScore_Model_4 <- lm(ValueScore ~ (FamilySedan + UpscaleSedan) *
                           PredictedReliability, data = CarValues)

ols_regress_mod(ValueScore_Model_4)

# Partial F test for adding the interaction terms.
# List the reduced (smaller) model first, then the full (larger) model.
anova(ValueScore_Model_3, ValueScore_Model_4)


#===============================================================================
# Concept Check (Question 8b): Check your answers
#===============================================================================
# Rerun the price model with UPSCALE sedan as the baseline. First create a
# dummy variable for small sedans (1 if small sedan, 0 otherwise), then use
# SmallSedan and FamilySedan as the predictors. Compare the intercept and
# slopes with your hand calculations.

CarValues$SmallSedan <- ifelse(CarValues$Size == "Small Sedan", 1, 0)

Price_Model_2 <- lm(Price ~ SmallSedan + FamilySedan, data = CarValues)

ols_regress_mod(Price_Model_2)
