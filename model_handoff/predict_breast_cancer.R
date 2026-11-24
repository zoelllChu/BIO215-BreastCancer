library(glmnet)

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