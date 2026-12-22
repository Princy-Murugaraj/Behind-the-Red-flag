
# Why Do Online Transactions Get Flagged?
## Fraud Detection & Transaction Risk Analysis

### 1. Project Overview

Online payment fraud is a major challenge for financial institutions.
This project explores historical transaction data to identify patterns
associated with fraud-labelled transactions and builds machine learning
models to detect potentially suspicious activity.

### 2. Dataset

Source: IEEE-CIS Fraud Detection (Kaggle)

- Training transactions: 590,540
- Fraud-labelled transactions: 20,663
- Fraud prevalence: approximately 3.5%

The dataset contains transaction amounts, product categories, card
information, email domains, device information and other features.

### 3. Exploratory Data Analysis — Key Findings

- Product category C recorded an observed fraud rate of 11.69%.
- Discover had the highest observed card-network fraud rate at 7.73%.
- Credit transactions had a 6.68% fraud rate, compared with 2.43% for debit.
- Mobile transactions had a 10.17% fraud rate, compared with 6.52% for desktop.
- Transactions with missing addr1 had an 11.78% fraud rate.
- Product C combined with credit cards recorded a 16.92% fraud rate.

These findings represent associations in this dataset, not proof of causation.

### 4. Machine Learning Approach

Two classification models were trained:

1. Random Forest
2. Extra Trees

Data was split into 80% training and 20% testing, using stratification
to preserve the fraud proportion.

Preprocessing included:
- Median imputation for numerical features.
- Missing-value replacement for categorical features.
- One-hot encoding for categorical variables.
- Class weighting to address class imbalance.

### 5. Model Performance

| Metric | Random Forest | Extra Trees |
|---|---:|---:|
| Accuracy | 0.8410 | 0.7736 |
| Precision | 0.1384 | 0.0995 |
| Recall | 0.6782 | 0.6797 |
| F1 Score | 0.2298 | 0.1736 |
| PR-AUC | 0.2274 | 0.1783 |

Random Forest performed better overall in this comparison, with a
recall of 67.82% and PR-AUC of
0.2274.

### 6. Business Interpretation

The analysis suggests that transaction characteristics, card
information, product categories and missing information can help
identify patterns associated with fraud.

A fraud detection system should balance catching suspicious transactions
with avoiding excessive false alerts. High recall alone is not enough
if too many legitimate customers are incorrectly flagged.

### 7. Limitations

- The dataset contains anonymised and encoded features.
- Historical patterns may not represent current fraud behaviour.
- Missing information does not automatically indicate fraud.
- The models were evaluated on a held-out portion of the training data.
- The current models require further tuning and validation before
  any real-world deployment.
- Random Forest feature importance does not establish causation.

### 8. Conclusion

This project demonstrates how exploratory data analysis and machine
learning can be combined to investigate online transaction fraud.

It also highlights an important practical challenge: detecting more
fraud while keeping false alerts under control.

### Tools & Technologies

Python | Pandas | NumPy | Matplotlib | Seaborn |
Scikit-learn | Jupyter Notebook
