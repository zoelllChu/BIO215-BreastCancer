<!-- README.md is generated from README.Rmd. Please edit that file -->

# bcPrediction

<!-- badges: start -->

<!-- badges: end -->

The goal of bcPrediction is to predict whether a breast mass is benign (B) or malignant (M) using a Ridge regularized logistic regression model, built on the WDBC dataset for the BIO215 capstone project.

## Installation

You can install the development version of bcPrediction like so:

``` r
remotes::install_github("zoelllChu/BIO215-BreastCancer")
```

## Input format

The input data frame or CSV file must contain exactly the 19 required numeric features. Features are matched by column name.

Do not include `diagnosis` or ID columns.

## Example

This is a basic example which shows you how to solve a common problem:

``` r
library(bcPrediction)
# load your input data
df <- read.csv(system.file("extdata", "example_input.csv", package = "bcPrediction"))

# run prediction
result <- predict_breast_cancer(df)
head(result)
```

## Model information

This package uses a 19-feature Ridge logistic regression classifier. The default classification threshold is 0.15. Model performance on the internal held-out test set:

AUROC: 0.9910

AUPRC: 0.9864

This evaluation comes from internal validation only. External clinical validation has not been performed.
