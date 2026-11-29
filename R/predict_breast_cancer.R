#' Predict Breast Cancer Status
#'
#' Predict whether a breast cancer sample is benign (B) or malignant (M)
#' using pre-trained Ridge regularized logistic regression from glmnet.
#' Input requires the full 30 nucleus-feature columns (raw scale, no manual scaling).
#' Column name: use concave.points_mean (dot, not space).
#'
#' @param newdata A data frame of new patient observations. Must contain all 30 features.
#' No ID or diagnosis column needed. Column names must match model_bundle$feature_names.
#' @param model_bundle List object containing trained glmnet model, feature names,
#' lambda, threshold, positive_class, negative_class. This is package built-in data.
#' @return Character vector: "B" = benign, "M" = malignant, same order as input rows.
#' @export
#' @name predict_breast_cancer
#' @examples
#' \dontrun{
#' data(model_bundle)
#' test_df <- read.csv(system.file("extdata/example_input.csv", package = "bcPrediction"))
#' pred <- predict_breast_cancer(test_df, model_bundle)
#' pred
#' }
predict_breast_cancer <- function(newdata, model_bundle) {
  # 按训练时的特征名称和顺序整理输入
  x_new <- as.matrix(
    newdata[, model_bundle$feature_names]
  )

  # 预测恶性概率
  prob <- as.numeric(
    predict(
      model_bundle$model,
      newx = x_new,
      s = model_bundle$lambda,
      type = "response"
    )
  )

  # 使用保存的阈值转换为 B/M 标签
  prediction <- ifelse(
    prob >= model_bundle$threshold,
    model_bundle$positive_class,
    model_bundle$negative_class
  )

  return(prediction)
}
