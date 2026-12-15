#' Breast Cancer Prediction with 30 WDBC Ridge Model
#'
#' Predict benign (B) / malignant (M) label from raw 30 WDBC nuclear features.
#' Classification rule: if malignant probability >= threshold, return "M", else "B".
#'
#' @param data A data frame with all 30 required WDBC features. Column names may use
#'   either underscores (concave_points_mean) or dots (concave.points_mean); both are accepted.
#' @param threshold Numeric, classification threshold, range 0.10 to 0.90, default = 0.50.
#' @return A data frame with columns: malignant_prob, threshold_used, pred_class
#' @export
#' @importFrom stats predict
predict_bc <- function(data, threshold = 0.50) {

  if (length(threshold) != 1 || !is.numeric(threshold) || is.na(threshold)) {
    stop("Threshold must be a single non-NA numeric value.")
  }
  if (threshold < 0.10 || threshold > 0.90) {
    stop("Threshold must be between 0.10 and 0.90 (inclusive).")
  }

  data_in <- data
  names(data_in) <- gsub("[. ]+", "_", names(data_in))

  required_cols <- c(
    "radius_mean", "texture_mean", "perimeter_mean", "area_mean", "smoothness_mean",
    "compactness_mean", "concavity_mean", "concave_points_mean", "symmetry_mean", "fractal_dimension_mean",
    "radius_se", "texture_se", "perimeter_se", "area_se", "smoothness_se",
    "compactness_se", "concavity_se", "concave_points_se", "symmetry_se", "fractal_dimension_se",
    "radius_worst", "texture_worst", "perimeter_worst", "area_worst", "smoothness_worst",
    "compactness_worst", "concavity_worst", "concave_points_worst", "symmetry_worst", "fractal_dimension_worst"
  )

  missing_cols <- setdiff(required_cols, names(data_in))
  if (length(missing_cols) > 0) {
    stop(sprintf("Missing required feature columns: %s", paste(missing_cols, collapse = ", ")))
  }

  non_numeric_cols <- required_cols[!sapply(data_in[, required_cols, drop = FALSE], is.numeric)]
  if (length(non_numeric_cols) > 0) {
    stop(sprintf("Non-numeric columns detected: %s", paste(non_numeric_cols, collapse = ", ")))
  }

  na_rows <- which(apply(data_in[, required_cols, drop = FALSE], 1, anyNA))
  if (length(na_rows) > 0) {
    warning(sprintf("NA values found in input rows: %s. Rows with NA cannot generate valid predictions.",
                    paste(na_rows, collapse = ", ")))
  }

  mod_bundle <- bcPrediction::model_bundle
  pred_mat <- as.matrix(data_in[, required_cols, drop = FALSE])

  malignant_prob <- predict(
    object = mod_bundle$model,
    newx   = pred_mat,
    s      = mod_bundle$lambda,
    type   = "response"
  )
  malignant_prob <- as.vector(malignant_prob)

  pred_class <- ifelse(malignant_prob >= threshold, "M", "B")

  out_df <- data.frame(
    malignant_prob  = malignant_prob,
    threshold_used  = threshold,
    pred_class      = pred_class,
    row.names = NULL
  )
  return(out_df)
}
