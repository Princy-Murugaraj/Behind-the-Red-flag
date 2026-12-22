\# 🚩 Behind the Red Flag

\### An Exploratory Data Analysis \& Machine Learning Investigation into Online Transaction Fraud



\*\*Why do some online transactions get flagged while others go through?\*\*



Online payment fraud is more than just suspicious transactions. Patterns in transaction amounts, card information, product categories, device types and missing information can all provide useful clues.



This project investigates those patterns using real-world transaction data and explores how machine learning can help identify potentially fraudulent activity.



\---



\## 🎯 Project Objectives



\- Explore patterns in legitimate and fraud-labelled transactions.

\- Identify transaction characteristics associated with higher fraud rates.

\- Investigate the role of missing information.

\- Analyse relationships between product categories and card types.

\- Build and compare machine learning models.

\- Understand the trade-off between detecting fraud and generating false alerts.



\## 📊 Dataset



\*\*IEEE-CIS Fraud Detection Dataset\*\*



Source: \[Kaggle — IEEE-CIS Fraud Detection](https://www.kaggle.com/competitions/ieee-fraud-detection/data)



\- 590,540 training transactions

\- 20,663 fraud-labelled transactions

\- Approximately 3.5% fraud prevalence



The original dataset is not included in this repository. Please download it from Kaggle and follow its competition rules.



\## 🔍 Key Findings



| Analysis | Observation |

|---|---|

| Product category | Category C had an 11.69% observed fraud rate. |

| Card network | Discover recorded a 7.73% observed fraud rate. |

| Card type | Credit transactions had a 6.68% rate vs. 2.43% for debit. |

| Device type | Mobile transactions had a 10.17% rate vs. 6.52% for desktop. |

| Missing information | Transactions missing `addr1` had an 11.78% rate. |

| Combined features | Product C + credit recorded a 16.92% rate. |



These are historical associations, not proof of causation.



\## 🤖 Machine Learning



Two classification models were trained and evaluated:



\- Random Forest

\- Extra Trees



\### Model Comparison



| Metric | Random Forest | Extra Trees |

|---|---:|---:|

| Accuracy | 84.10% | 77.36% |

| Precision | 13.84% | 9.95% |

| Recall | 67.82% | 67.97% |

| F1 Score | 22.98% | 17.36% |

| PR-AUC | 22.74% | 17.83% |



\*\*Selected model: Random Forest\*\*



It achieved the stronger overall balance in this comparison. However, its low precision highlights the challenge of false alerts in highly imbalanced fraud detection.



\## 📈 Visualisations



The project includes:

\- Fraud distribution and transaction amount analysis

\- Product and card category comparisons

\- Device and email-domain analysis

\- Missing-information analysis

\- Transaction-time patterns

\- Product/card combination heatmap

\- Confusion matrix

\- Precision-recall curve

\- Feature importance

\- Model performance comparison



\## 🛠️ Tools \& Technologies



\- Python

\- Pandas and NumPy

\- Matplotlib and Seaborn

\- Scikit-learn

\- Jupyter Notebook

\- SQL

\- Power BI (dashboard guide and measures)



\## 📁 Project Structure



```text

behind-the-red-flag/

│

├── README.md

├── .gitignore

├── data/

│   └── DATA\_README.md

├── python/

│   ├── online\_transaction\_fraud\_analysis.ipynb

│   └── requirements.txt

├── sql/

│   ├── 01\_create\_tables.sql

│   └── 02\_fraud\_analysis.sql

├── power\_bi/

│   ├── measures.dax

│   └── dashboard\_build\_guide.md

└── reports/

&#x20;   ├── final\_project\_report.md

&#x20;   ├── final\_project\_findings.csv

&#x20;   └── visualisations/

```



\## ⚠️ Limitations



\- Dataset features are anonymised or encoded.

\- Historical associations do not establish causation.

\- Fraud prevalence is low, making accuracy alone misleading.

\- The models require further tuning and validation before real-world deployment.



\## 💡 Final Takeaway



Fraud detection isn't simply about identifying suspicious transactions. It's about understanding patterns, managing risk and finding the right balance between catching fraud and avoiding unnecessary alerts.



This project demonstrates how data analysis and machine learning can work together to investigate that challenge.



\---



\*\*Project Category:\*\* Data Analytics | Fraud Analytics | Machine Learning

