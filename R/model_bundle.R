#' Bundled Ridge Model for WDBC Breast Cancer Prediction
#'
#' A list object storing the trained cv.glmnet ridge model and associated metadata.
#'
#' @format A list of 6 elements:
#' \describe{
#'   \item{model}{cv.glmnet object, the fitted cross-validated ridge regression model}
#'   \item{feature_names}{Character vector, names of the 30 WDBC input features}
#'   \item{lambda}{Numeric, the selected lambda value for prediction}
#'   \item{threshold}{Numeric, default classification threshold (0.5)}
#'   \item{negative_class}{Character, label for benign class ("B")}
#'   \item{positive_class}{Character, label for malignant class ("M")}
#' }
#' @source Pre-trained ridge model built on WDBC dataset
"model_bundle"
