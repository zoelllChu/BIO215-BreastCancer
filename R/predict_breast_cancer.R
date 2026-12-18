#' Predict breast cancer probability
#'
#' @param newdata A data frame of input features
#' @param model_bundle trained ridge model bundle
#' @return predicted probability
#' @export
predict_breast_cancer_prob <- function(newdata, model_bundle) {
  if (!requireNamespace("glmnet", quietly = TRUE)) {
    stop("Package 'glmnet' is required. Please install it first.")
  }
  if (!is.data.frame(newdata) || nrow(newdata) == 0) {
    stop("newdata must be a data.frame with at least one row.")
  }
  if (anyDuplicated(names(newdata))) {
    stop("Input column names must be unique.")
  }

  required <- model_bundle$feature_names
  missing <- setdiff(required, names(newdata))
  if (length(missing) > 0) {
    stop(paste("Missing required columns:", paste(missing, collapse = ", ")))
  }
  features <- newdata[, required, drop = FALSE]
  if (!all(vapply(features, is.numeric, logical(1)))) {
    stop("All required feature columns must be numeric.")
  }
  x_new <- as.matrix(features)
  if (anyNA(x_new) || !all(is.finite(x_new))) {
    stop("Required feature values must be finite and contain no missing values.")
  }

  as.numeric(predict(
    model_bundle$model,
    newx = x_new,
    s = model_bundle$lambda,
    type = "response"
  ))
}

# Class interface required by the coursework R package.
# The default comes from the saved model (0.15 for the final 19-feature release).
#' Predict breast mass class (B / M)
#'
#' @param newdata A data frame of input features
#' @param model_bundle trained ridge model bundle; if NULL, the final 19-feature model bundled in the package is loaded automatically
#' @param threshold probability cutoff
#' @return classification label
#' @export
predict_breast_cancer <- function(newdata,
                                  model_bundle = NULL,
                                  threshold = NULL) {
  if (is.null(model_bundle)) {
    rds_path <- system.file("extdata", "ridge_model_final.rds", package = "bcPrediction")
    if (rds_path == "") {
      stop("Could not locate ridge_model_final.rds inside the package.")
    }
    model_bundle <- readRDS(rds_path)
  }
  if (is.null(threshold)) {
    threshold <- model_bundle$threshold
  }
  
  if (!is.numeric(threshold) || length(threshold) != 1 ||
      is.na(threshold) || !is.finite(threshold) ||
      threshold < 0.10 || threshold > 0.90) {
    stop("threshold must be one finite number between 0.10 and 0.90.")
  }
  
  prob <- predict_breast_cancer_prob(newdata, model_bundle)
  ifelse(prob >= threshold,
         model_bundle$positive_class,
         model_bundle$negative_class)
}

