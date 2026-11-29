---
title: "bcPrediction"
output: github_document
---

# bcPrediction

Breast Cancer Diagnosis Prediction with Ridge Regularized Logistic Regression

## Description

This R package is built for the BIO215 capstone project. It predicts whether a breast mass is benign (B) or malignant (M) using a pre-trained Ridge regularized logistic regression model from the `glmnet` package. The model uses 30 numerical nuclear feature measurements from the Wisconsin Diagnostic Breast Cancer dataset.

## Installation

Install from GitHub (group repository):

``` r
remotes::install_github("zoelllChu/BIO215-BreastCancer")
```

## Input format

The input data frame or CSV file **must contain exactly 30 numeric features**, following the feature order used for model training.

\- Do not include `diagnosis` or ID columns

\- Column names need to match the original Wisconsin breast cancer feature names

\- An example input file `example_input.csv` is included in this package for testing.

## Usage example

``` r
# Load package
library(bcPrediction)

# Read example input
input_data <- read.csv("example_input.csv")

# Run prediction
pred_result <- predict_bc(input_data)

# Check results
pred_result
```

## Classification threshold

The Ridge logistic regression model uses a fixed threshold stored inside the model bundle.

\- Malignancy probability ≥ threshold → `M` (malignant)

\- Malignancy probability \< threshold → `B` (benign) This threshold is consistent with the original model trained by the group lead.

## Model information

-   Model type: Ridge regularized logistic regression (`glmnet::cv.glmnet`, binomial family)
-   Lambda: selected via cross-validation
-   Model bundle `ridge_model.rds` stores the trained model, lambda value, feature sequence, classification threshold and label definition.

## Validation

`example_predictions.csv` stores the expected prediction results for `example_input.csv`. Team members can use this file to verify consistency between this R package and the Shiny web app.
