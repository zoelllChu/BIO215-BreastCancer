# BIO215 Breast Cancer Classification

**状态：开发中；模型与预测接口尚未最终确定。**

使用 Wisconsin Diagnostic Breast Cancer 数据集，比较 Ridge 逻辑回归与随机森林，完成模型解释、Shiny 网站和可从 GitHub 安装的 R 包。

## 分工与时间

| 成员 | 技术任务 | 报告章节 |
| --- | --- | --- |
| 朱 | 模型、评估、特征重要性、SHAP | Materials and Methods；Results |
| 张 | Shiny 数据库与预测模块 | Introduction；Website Usage |
| 符 | R 包、函数文档、GitHub 安装说明 | Abstract；Discussion and Conclusion |

- 2026-11-30 前：三项最小交付完成并联合测试。
- 2026-12-09 前：报告初稿完成。
- 2026-12-18 23:59 前：由一名组员提交。
- 最终 GitHub 仓库须公开，Shiny 网站与仓库至少维持可访问至 2027-01-15。

## 目录

```text
analysis/                 建模代码、评估结果；朱维护
  split_manifest.csv      已固定的训练/测试划分
inst/extdata/
  data.csv                原始数据，保留 ID 和 diagnosis
shiny/                    网站代码；张维护
report/                   报告草稿、图表与截图
README.md                 项目首页与进度
.gitignore                不跟踪的本地临时文件
```

符后续在仓库根目录建立 R 包结构（DESCRIPTION、NAMESPACE、R/、man/ 等），并按作业要求添加 README.Rmd，生成 README.md。当前仓库还不是可安装的 R 包。

## 数据与共同约定

- 569 条记录，B=357、M=212；30 个数值特征。
- 数据源：[Kaggle](https://www.kaggle.com/datasets/uciml/breast-cancer-wisconsin-data)；原始来源：[UCI](https://doi.org/10.24432/C5DW2B)，Wolberg et al. (1993)。
- UCI 数据集采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)；保留来源与署名。本仓库代码的许可证由小组后续确定，数据许可证不自动适用于代码。
- 原始数据不直接修改；剔除末尾全空列，ID 与 diagnosis 不作为预测输入。
- M（恶性）为阳性类别；预测概率统一指 P(M)。
- 固定划分见 analysis/split_manifest.csv：训练 454 条，测试 115 条。source_row 是原始 CSV 的第几条数据记录，从 1 开始，不含表头；优先按 ID 核对。
- 调参、特征选择和阈值选择只使用训练数据；网页与 R 包必须使用相同的模型、预处理和分类阈值。
- 暂定预测函数输入为包含约定特征列的 data.frame，每行一个样本；输出为等长的 B/M 标签向量。可额外提供 P(M)，但不能只返回概率。
- R 的 read.csv() 默认会把列名中的空格改为点号。字段映射、最终特征集合与阈值由朱确认后同步给张和符，当前暂未冻结。

## 当前待办

- [ ] 朱：上传可从读取 CSV 开始运行的建模代码，注明运行方式和依赖。
- [ ] 朱：确定模型、预处理、特征列表、阈值及示例输入，完成评估和解释。
- [ ] 张：实现数据浏览、可视化、下载与预测模块，部署 shinyapps.io。
- [ ] 符：建立 R 包，补充函数文档、示例和 README.Rmd，验证 GitHub 安装。
- [ ] 全组：同一输入在模型脚本、R 包和网站中预测一致。
- [ ] 全组：确认 BIO215 的 AI 使用与披露要求，按实际使用情况记录。

## 协作方式

每个任务或问题建立一个 Issue，写明负责人、验收标准与截止日。修改前同步最新版本；代码修改建议在个人分支提交，再通过 Pull Request 请另一位组员检查后合并。避免同时修改同一份报告文件；提交说明应描述具体变化。

Shiny 链接、R 包安装命令和最终性能结果将在可运行、可核验后补充。
