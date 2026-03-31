# Load the dataset
loan_data <- read.csv("loan_default.csv")
library(psych)
describe(loan_data)

# Mean Comparison Using ANOVA
# Ensure Default is a factor
loan_data$Default <- as.factor(loan_data$Default)

# Since the sample sizes are highly unbalanced, it is recommended to use Welch’s ANOVA:
credit_anova <- oneway.test(CreditScore ~ Default, data = loan_data, var.equal = FALSE)
credit_anova

# Welch ANOVA for DebtToIncome
dti_anova <- oneway.test(DebtToIncome ~ Default, data = loan_data, var.equal = FALSE)
dti_anova

# Visualization
library(ggplot2)

# Boxplot for CreditScore
ggplot(loan_data, aes(x = Default, y = CreditScore, fill = Default)) +
  geom_boxplot() +
  scale_x_discrete(labels = c("Non-default", "Default")) +
  labs(title = "Credit Score by Default Status", x = "", y = "Credit Score") +
  theme_minimal() +
  theme(legend.position = "none")

# Boxplot for DebtToIncome
ggplot(loan_data, aes(x = Default, y = DebtToIncome, fill = Default)) +
  geom_boxplot() +
  scale_x_discrete(labels = c("Non-default", "Default")) +
  labs(title = "Debt-to-Income Ratio by Default Status", x = "", y = "Debt-to-Income (%)") +
  theme_minimal() +
  theme(legend.position = "none")

# Logistic Regression Full Model
full_model <- glm(Default ~ CreditScore + DebtToIncome + Income + 
                    LoanAmount + EmploymentYears + HomeOwner,
                  data = loan_data, family = binomial)
summary(full_model)

# Compute odds ratios for CreditScore and DebtToIncome
odds_ratios <- exp(coef(full_model)[c("CreditScore", "DebtToIncome")])
odds_ratios

# Compute 95% confidence intervals for these ORs
confint(full_model)[c("CreditScore", "DebtToIncome"), ] |> exp()

# Logistic Regression Null Model
null_model <- glm(Default ~ 1, data = loan_data, family = binomial)
summary(null_model)

# Compare null and full models using likelihood ratio test
anova(null_model, full_model, test = "Chisq")
