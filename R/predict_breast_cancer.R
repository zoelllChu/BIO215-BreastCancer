#' Predict breast cancer probability
#'
#' @param newdata data frame of input features
#' @param model_bundle trained ridge model bundle
#' @return predicted probability
#' @export
# Probability interface for the Shiny application.
# The model expects original-scale measurements, not separately scaled inputs.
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
predict_breast_cancer <- function(newdata, model_bundle,
                                 threshold = model_bundle$threshold) {
  if (!is.numeric(threshold) || length(threshold) != 1 ||
      is.na(threshold) || !is.finite(threshold) ||
      threshold < 0.10 || threshold > 0.90) {
    stop("threshold must be one finite number between 0.10 and 0.90.")
  }
  prob <- predict_breast_cancer_prob(newdata, model_bundle)
  ifelse(prob >= threshold,
         model_bundle$positive_class, model_bundle$negative_class)
}
