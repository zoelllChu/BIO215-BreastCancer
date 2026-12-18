#' Model bundle for breast cancer prediction
#'
#' A pre-trained Ridge regularized logistic regression model built with glmnet,
#' including fitted model, feature names, lambda and classification threshold.
#'
#' @format A list with 4 elements:
#' \describe{
#'   \item{model}{Fitted glmnet Ridge model}
#'   \item{feature_names}{Required input feature names}
#'   \item{lambda}{Selected lambda value}
#'   \item{threshold}{Probability cutoff (0.5)}
#' }
#'
#' @source Wisconsin Diagnostic Breast Cancer Dataset
#' @keywords data
"model_bundle"
