"""
📊 Credit Default Risk Analysis (R)

📌 Project Overview

Credit risk assessment is a critical task for financial institutions, as loan defaults can lead to significant financial losses.

This project develops an interpretable statistical model to identify key drivers of loan default and quantify their impact on default probability. The analysis combines statistical testing and logistic regression to provide actionable insights for risk management.

⸻

💼 Business Problem

Banks and lenders need to answer a key question:

👉 Which customers are most likely to default, and why?

This project addresses this by:
	•	Identifying high-risk borrower profiles
	•	Quantifying the impact of financial indicators
	•	Supporting data-driven lending decisions

⸻

🎯 Objectives
	•	Perform exploratory data analysis on borrower characteristics
	•	Test differences between default vs non-default groups
	•	Build a predictive model for default probability
	•	Interpret results in a business-relevant way

⸻

📂 Dataset

The dataset (loan_default.csv) includes borrower-level information:
	•	CreditScore
	•	DebtToIncome
	•	Income
	•	LoanAmount
	•	EmploymentYears
	•	HomeOwner
	•	Default (0 = Non-default, 1 = Default)

⸻

🛠️ Methodology

1. Exploratory Data Analysis
	•	Summary statistics using psych::describe()
	•	Data preprocessing (factor conversion)

2. Statistical Testing
	•	Welch’s ANOVA (robust to unequal sample sizes)
	•	Variables tested:
	•	CreditScore
	•	DebtToIncome

3. Data Visualization
	•	Boxplots to compare distributions across default groups
	•	Implemented with ggplot2

4. Predictive Modeling
	•	Logistic Regression Model:
Default ~ CreditScore + DebtToIncome + Income + LoanAmount + EmploymentYears + HomeOwner
	•	Model evaluation:
	•	Likelihood Ratio Test
	•	Odds Ratios
	•	Confidence Intervals

⸻

📈 Key Insights (Business-Oriented)
	•	📉 Lower credit scores significantly increase default risk
→ Customers with weaker credit histories are more likely to default
	•	📈 Higher debt-to-income ratios strongly predict default
→ Over-leveraged borrowers pose higher financial risk
	•	⚖️ Model confirms both variables as statistically significant drivers
→ These factors should be prioritized in credit assessment policies
	•	✅ Full model significantly outperforms baseline model
→ Demonstrates strong explanatory power for default behavior

⸻

🧠 Model Interpretation
	•	Odds ratios quantify how each variable affects default likelihood
	•	For example:
	•	Increase in Debt-to-Income → Higher odds of default
	•	Increase in Credit Score → Lower odds of default

This makes the model interpretable and suitable for real-world decision-making, unlike black-box models.

⸻

🚀 Business Impact

This analysis can help financial institutions:
	•	Improve credit approval strategies
	•	Identify high-risk applicants early
	•	Reduce default rates and financial losses
	•	Support transparent and explainable decision-making

⸻

💻 Technologies Used
	•	R
	•	Packages:
	•	psych
	•	ggplot2

⸻

▶️ How to Run
	1.	Clone the repository
	2.	Open the R script in RStudio
	3.	Install required packages:

install.packages(c("psych", "ggplot2"))


	4.	Run the script

⸻

## 📁 Project Structure

credit-default-risk-analysis/
│
├── data/
│   └── loan_default.csv
│
├── scripts/
│   └── analysis.R
│
├── reports/
│   └── report.pdf
│
└── README.md

⸻

🧩 Skills Demonstrated
	•	Statistical analysis (ANOVA, hypothesis testing)
	•	Logistic regression modeling
	•	Data storytelling & business interpretation
	•	Data visualization
	•	Reproducible analysis in R

⸻

🔮 Future Improvements
	•	Model validation (ROC, AUC)
	•	Handle class imbalance
	•	Apply machine learning models (Random Forest, XGBoost)
	•	Deploy as interactive dashboard (Shiny)

⸻

👤 Author

Jinxi Zhang
Aspiring Data Analyst / Data Scientist
"""
