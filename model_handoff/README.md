# Ridge 模型交接说明

版本：v0.1（最小交付版本）｜日期：2026-11-24｜建模负责人：朱

任务：根据 30 个细胞核数值特征，预测乳房肿块为良性（B）或恶性（M）。最终模型为 Ridge 正则化逻辑回归。

## 文件用途

| 文件 | 用途 |
| --- | --- |
| ridge_model.rds | 已训练模型、特征顺序、lambda、分类阈值和标签定义 |
| predict_breast_cancer.R | 可直接调用的预测函数 |
| example_input.csv | 5 行示例输入，包含 30 个特征，不含 ID 或 diagnosis |
| example_predictions.csv | 上述 5 行输入的预期模型预测，用于核对接入结果 |

`model_bundle` 是 R 对象的变量名，不是算法名称。`model_bundle$model` 是拟合好的模型；`model_bundle$feature_names` 是需要的特征；`model_bundle$lambda` 是已选定参数；`model_bundle$threshold` 为 0.5。

## 快速使用

先将 R 的工作目录设到本 README 所在文件夹。首次使用如未安装 glmnet，在 Console 运行：

```r
install.packages("glmnet")
```

然后运行：

```r
source("predict_breast_cancer.R")
model_bundle <- readRDS("ridge_model.rds")
newdata <- read.csv("example_input.csv")

result <- predict_breast_cancer(newdata, model_bundle)
result

expected <- read.csv("example_predictions.csv")
identical(result, expected$Prediction)
```

示例预测应为 `M M M M M`，最后的核对结果应为 `TRUE`。这是模型输出一致性测试，不是准确率测试；这 5 个预期标签也不代表真实诊断标签。建模方已确认新 R 会话中的读取和一致性测试通过；接入者收到文件后请再次运行核对。

制作环境（来自已生成报告）：R 4.5.0、glmnet 5.2、Matrix 1.7-3。

## 输入、输出与固定设置

- 输入：data.frame，每行一个样本，包含全部 30 个特征，数值型，无缺失。字段名以示例 CSV 和 `model_bundle$feature_names` 为准。
- 函数按保存的特征名称排列列顺序；当前不包含完整的输入校验，网站和 R 包接入时需补充缺列、非数值、缺失值等错误提示。
- 使用 R 默认 `read.csv()` 读取原 Kaggle CSV 时，带空格的列名会转成点号，例如 `concave points_mean` → `concave.points_mean`。其他读取方式需统一字段名称后调用。
- 不把 ID 和 diagnosis 作为输入，不对新数据另外执行 `scale()`；模型接收原始数值尺度的特征。
- 使用保存的 lambda（当前约 0.03827041，以文件内值为准），不在预测时重新调参。
- P(M) ≥ 0.5 返回 M，否则返回 B。输出是与输入行数相同的 B/M 字符向量，顺序与输入一致。
- 示例 CSV 可作为新输入的格式模板；无需运行训练、交叉验证或 SHAP 代码即可使用本模型。

## 两位组员的接入约定

- 张（Shiny）：应用启动时读取模型和函数，整理用户输入后调用预测函数。网页字段名称、预处理和阈值与本交接保持一致。
- 符（R 包）：将同一个已训练模型纳入包，封装并导出预测函数，提供文档和示例。此文件夹本身还不是可安装的 R 包。
- 接入后，用同一份 example_input.csv 验证网站和 R 包均返回相同的 5 个标签。出现差异先检查字段名、列顺序、输入数值、lambda 和阈值，不重新训练来替代当前模型。
- 后续模型或接口有变化时，朱会同步更新模型文件、示例预期输出和本说明，并通知两位组员。

## 分析来源

训练与评估代码：215_Model.qmd；完整运行结果：215_Model.html。两者位于本地 Final Project 文件夹，建议另上传至仓库 analysis/ 供查阅。

数据：[Kaggle Breast Cancer Wisconsin (Diagnostic)](https://www.kaggle.com/datasets/uciml/breast-cancer-wisconsin-data)，原始来源：[UCI 数据集 DOI](https://doi.org/10.24432/C5DW2B)。本交接用于课程项目，不是经过临床验证的诊断产品。
