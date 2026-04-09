# 📊 Credit Default Risk Analysis (R)

## 📌 Overview

Assess loan default risk using **logistic regression** in R.  
Identify key drivers and provide **actionable insights** for financial institutions.

---

## 💼 Problem

Which customers are most likely to default, and why?

- Identify high-risk borrower profiles
- Quantify impact of financial indicators
- Support data-driven lending decisions

---

## 🎯 Objectives

- EDA on borrower characteristics
- Test differences: default vs non-default
- Build & refine logistic regression model
- Interpret results for business decisions

---

## 📂 Dataset

~300 borrowers (`loan_default.csv`):

| Variable          | Description                    |
| ----------------- | ------------------------------ |
| `CreditScore`     | Credit rating score            |
| `DebtToIncome`    | Debt-to-income ratio           |
| `Income`          | Annual income                  |
| `LoanAmount`      | Loan amount                    |
| `EmploymentYears` | Years of employment            |
| `HomeOwner`       | Home ownership (Yes/No)        |
| `Default`         | Loan default (0 = No, 1 = Yes) |

---

## 🛠️ Methodology

- **EDA:** summary stats, factor conversion
- **Statistical Testing:** Welch’s ANOVA
- **Visualization:** boxplots using `ggplot2`
- **Modeling:** logistic regression (`Default ~ CreditScore + DebtToIncome + Income + LoanAmount + EmploymentYears + HomeOwner`)
- **Evaluation:** odds ratios, likelihood ratio test, confidence intervals

---

## 📈 Key Insights

- Lower credit scores → higher default risk
- Higher debt-to-income → higher default probability
- Both variables are statistically significant
- Full model outperforms baseline

---

## 🚀 Business Impact

- Improve credit approval strategies
- Identify high-risk borrowers early
- Reduce default rates & losses
- Support transparent decision-making

---

## 🔮 Future Improvements

- Model validation (ROC, AUC)
- Handle class imbalance
- Explore machine learning models (Random Forest, XGBoost)
- Deploy interactive dashboard (Shiny)

---

## 💻 Technologies

R | Packages: `psych`, `ggplot2`, `stats`

---

## ▶️ Run

```r
install.packages(c("psych","ggplot2"))
# open and run scripts in RStudio
```

📁 Structure

```
credit-default-risk-analysis/
├── data/        # dataset
├── scripts/     # analysis scripts
├── reports/     # PDF report
└── README.md
```

🧩 Skills

```
	•	Logistic regression & interpretation
	•	EDA & statistical testing
	•	Data visualization & storytelling
	•	Reproducible analysis in R
```

⸻

👤 Author - Jinxi Zhang
