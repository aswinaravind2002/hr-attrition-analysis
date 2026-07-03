# 🧑‍💼 HR Employee Attrition Analysis

> An end-to-end data analytics project identifying key drivers of employee attrition using Python, MySQL, Machine Learning, and Power BI.

---

## 📌 Problem Statement

IBM is experiencing a **16.1% employee attrition rate** — meaning 237 out of 1,470 employees have left the organization. This project aims to:

- Identify the **root causes** of employee attrition
- Build a **predictive ML model** to flag at-risk employees
- Provide **actionable business recommendations** for HR leadership to improve retention

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy) | Data cleaning & preprocessing |
| Matplotlib & Seaborn | Exploratory data analysis & visualizations |
| Scikit-learn | Machine learning models & evaluation |
| XGBoost | Best performing attrition prediction model |
| Imbalanced-learn (SMOTE) | Fixing class imbalance (16% vs 84%) |
| MySQL | Business SQL queries & data storage |
| Power BI | Interactive 3-page dashboard |

---

## 📁 Project Structure

```
hr-attrition-analysis/
│
├── 📓 notebooks/
│   └── hr_attrition_eda_ml.ipynb     ← Full EDA + ML pipeline
│
├── 📊 data/
│   └── README.md                      ← Dataset source & instructions
│
├── 🖼️ images/
│   ├── page1_overview.png             ← Dashboard Page 1
│   ├── page2_demographics.png         ← Dashboard Page 2
│   └── page3_ml_insights.png          ← Dashboard Page 3
│
├── 📄 sql/
│   └── hr_queries.sql                 ← 6 business SQL queries
│
├── 📊 dashboard/
│   └── hr_attrition_dashboard.pbix    ← Power BI dashboard file
│
├── 📝 memo/
│   └── business_memo.pdf              ← 1-page business summary
│
└── README.md
```

---

## 📅 Project Roadmap

| Day | Task | Status |
|---|---|---|
| Day 1–2 | Data cleaning + EDA notebook | ✅ Done |
| Day 3 | MySQL setup + 6 SQL queries | ✅ Done |
| Day 4–5 | ML model building + feature importance | ✅ Done |
| Day 6–7 | Power BI dashboard (3 pages) | ✅ Done |
| Day 8 | README + business memo | ✅ Done |

---

## 🔍 Key Findings

### 📊 EDA Insights
- Overall attrition rate: **16.1%** (237 of 1,470 employees)
- **Sales department** has the highest attrition at **20.6%**
- **Overtime workers** leave at **30.5%** vs only **10.4%** for non-overtime — a 3x difference
- Employees **under 25** leave at a rate of **34.4%** — highest of any age group
- **Sales Representatives** have the highest job-role attrition at **39.8%**
- Poor work-life balance (score 1) leads to **31.3% attrition** — double the average

### 🤖 ML Model Insights
- **Overtime** is the #1 predictor of attrition (permutation importance)
- **Job satisfaction** and **environment satisfaction** both rank in the top 7 drivers
- Employees with **stock options** are significantly less likely to leave
- **Lower job levels** (junior roles) show higher attrition risk
- **Daily rate** and **job involvement** are also meaningful predictors

---

## 🤖 ML Model Results

Three models were trained and compared using SMOTE-balanced data:

| Model | Accuracy | Precision | Recall | F1 Score | ROC-AUC |
|---|---|---|---|---|---|
| Logistic Regression | 73.68% | 72.80% | 74.59% | 73.68% | 73.70% |
| Random Forest | 92.91% | 95.63% | 89.75% | 92.60% | 92.88% |
| **XGBoost** ✅ | **93.32%** | **96.07%** | **90.16%** | **93.02%** | **93.28%** |

**XGBoost** was selected as the best model based on:
- Highest accuracy (93.3%) and precision (96.1%)
- Strong recall (90.2%) — catches 9 out of 10 real leavers
- Only 23 false negatives out of 494 test employees

> **Note:** Default XGBoost gain-based feature importance was found to be biased toward high-cardinality categorical features. Permutation importance was used instead — a model-agnostic method that correctly identified Overtime as the #1 driver, consistent with EDA and SQL findings.

---

## 📊 Dashboard Preview

### Page 1 — Overview
![Overview Dashboard](images/page1_overview.png)

### Page 2 — Department & Demographics
![Demographics Dashboard](images/page2_demographics.png)

### Page 3 — ML Insights
![ML Insights Dashboard](images/page3_ml_insights.png)

---

## 🗄️ SQL Business Queries

Six business questions answered using MySQL:

| Query | Business Question |
|---|---|
| Q1 | What is the overall attrition rate? |
| Q2 | Which department has the highest attrition? |
| Q3 | Do overtime employees leave more? |
| Q4 | What is the average salary of employees who left vs stayed? |
| Q5 | Which job role has the highest attrition? |
| Q6 | Does work-life balance affect attrition? |

See full queries in [`sql/hr_queries.sql`](sql/hr_queries.sql)

---

## 🚀 How to Run This Project

### Prerequisites
- Python 3.8+
- MySQL 8.0+
- Power BI Desktop
- Jupyter Notebook or VS Code

### Step 1 — Clone the Repository
```bash
git clone https://github.com/yourusername/hr-attrition-analysis.git
cd hr-attrition-analysis
```

### Step 2 — Install Python Dependencies
```bash
pip install pandas numpy matplotlib seaborn scikit-learn xgboost imbalanced-learn jupyter mysql-connector-python sqlalchemy pymysql
```

### Step 3 — Download the Dataset
- Download from [Kaggle — IBM HR Analytics Dataset](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- Save as `WA_Fn-UseC_-HR-Employee-Attrition.csv`
- Place in the `/data` folder

### Step 4 — Run the Notebook
```bash
jupyter notebook notebooks/hr_attrition_eda_ml.ipynb
```
Run all cells from top to bottom.

### Step 5 — Set Up MySQL
```sql
CREATE DATABASE hr_analytics;
USE hr_analytics;
```
Then run the Python notebook to load data into MySQL, and execute queries from `sql/hr_queries.sql`.

### Step 6 — Open Power BI Dashboard
- Open `dashboard/hr_attrition_dashboard.pbix` in Power BI Desktop
- Refresh data source if prompted

---

## 💡 Business Recommendations

Based on analysis findings, the following actions are recommended for HR leadership:

| Priority | Recommendation | Impact |
|---|---|---|
| 🔴 High | Introduce overtime limits and comp-off policy | Reduces top attrition driver |
| 🔴 High | Review Sales department compensation structure | Addresses 20.6% dept attrition |
| 🟡 Medium | Launch retention program for under-25 employees | Targets highest-risk age group |
| 🟡 Medium | Expand stock option schemes to junior roles | Stock options significantly reduce attrition |
| 🟢 Low | Conduct quarterly job satisfaction surveys | Early warning system for at-risk employees |
| 🟢 Low | Introduce work-life balance initiatives | Poor WLB doubles attrition rate |

---

## 📈 Methodology Notes

- **Class imbalance** (16% vs 84%) was addressed using SMOTE oversampling
- **Feature importance** was validated using permutation importance instead of default gain-based XGBoost importance, which was found to be biased toward high-cardinality categorical features
- **Model evaluation** used F1 Score and Recall as primary metrics (not just accuracy) due to the imbalanced nature of the problem
- **Business validation** — all ML findings were cross-checked against EDA charts and SQL query results

---

## 👤 Author
Aswin Aravind 
📧 aswinaravind2019@gmail.com  

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgements

- Dataset: [IBM HR Analytics — Kaggle](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset)
- Inspired by real-world HR analytics use cases in people analytics