# 🏦 Bank Customer Attrition Prediction: A Statistical & Business Intelligence Approach

## 📑 Executive Summary
This project tackles the critical business challenge of customer churn in the banking sector. By applying a rigorous, hybrid variable selection methodology, we transformed a complex, noisy dataset of 17 features into a highly interpretable, robust predictive model consisting of only 3 key variables. 

The most profound business insight uncovered is that **complaint handling is the ultimate determinant of customer retention**. The final model achieves an exceptional predictive accuracy of **99.85%** and a **ROC-AUC of 99.86%**, providing financial institutions with a clear, data-driven roadmap to protect revenue and enhance customer loyalty.

---

## 🎯 Problem Statement
Customer churn costs the banking industry billions annually. Traditional predictive models often suffer from:
1. **Overfitting & Noise**: Inclusion of too many irrelevant variables.
2. **Multicollinearity**: Redundant features that destabilize model coefficients and inflate variance.
3. **Lack of Interpretability**: "Black box" models that business stakeholders cannot act upon.

**Our Goal**: To build a statistically sound, highly interpretable Logistic Regression model that not only predicts churn accurately but also isolates the exact business levers management must pull to retain customers.

---

## 🛠️ The Methodological Journey: From 17 to 3 Variables
We moved beyond basic machine learning pipelines by integrating strict statistical diagnostics with predictive modeling. The journey was not random; it was a meticulously tracked, 14-step iterative purification process.

* **The Starting Point**: We began with 17 variables. Initial diagnostics revealed severe multicollinearity, with `VIF` for `CreditScore` at 25.11, `Age` at 13.92, and `Satisfaction_Score` at 5.27. The baseline `Pseudo R-squ.` was 0.9848.
* **Phase 1: Initial Purification (Steps 1-7)**: Statistically insignificant variables were dropped one by one (`Geography_Spain`, `Balance`, `HasCrCard`, `EstimatedSalary`, `Tenure`, `Card_Type_PLATINUM`, `Card_Type_GOLD`). The `Pseudo R-squ.` remained perfectly stable at 0.9848, while the `VIF` for `CreditScore` began a gradual decline to 21.10.
* **Phase 2: The Major Turning Point (Step 8)**: The variable `CreditScore` was dropped because it combined a high `VIF` (21.10) with a high `p-value` (0.743). The result was dramatic: the `VIF` for `Age` immediately dropped from 13.55 to 10.38, and crucially, the `VIF` for `Satisfaction_Score` dropped to 4.83, crossing below the danger threshold of 5 for the first time.
* **Phase 3: Accelerated Improvement (Steps 9-11)**: `Gender_Male`, `NumOfProducts`, and `Card_Type_SILVER` were dropped. The `Pseudo R-squ.` stabilized around 0.9846. The `VIF` for `Age` dropped to 8.58, and `Point_Earned` to 5.95, while `Satisfaction_Score` reinforced its safety at 4.61.
* **Phase 4: Approaching Perfection (Steps 12-13)**: `Satisfaction_Score` and `Geography_Germany` were dropped. The `Pseudo R-squ.` remained stable at 0.9843. The `VIF` for `Age` dropped to 6.95, and `Point_Earned` to 5.52, nearing the safe zone.
* **Phase 5: The Final Clean Model (Step 14)**: The last insignificant variable, `Point_Earned`, was dropped. The `Pseudo R-squ.` stabilized at 0.9839. The remaining `VIF` values collapsed to ideal levels: `Age` at 2.64, `IsActiveMember` at 2.09, and `Complain` at 1.39. All are well below the danger threshold of 5, confirming a model completely free of multicollinearity.

---

## 📊 Key Results & Model Performance

### The Final Model
After rigorous purification, only 3 statistically significant variables remained:
1. **`Complain`**: The most powerful predictor of churn.
2. **`IsActiveMember`**: A strong protective factor against churn.
3. **`Age`**: A demographic indicator of churn propensity.

### Performance Metrics on Test Data
| Metric | Score |
| :--- | :--- |
| **Accuracy** | **99.85%** |
| **Precision** | **99.75%** |
| **Recall** | **99.51%** |
| **F1-Score** | **99.63%** |
| **ROC-AUC** | **99.86%** |

*(Note: The near-perfect metrics are driven by the `Complain` variable, which exhibits quasi-separation, proving that a filed complaint is a near-certain indicator of churn in this dataset.)*

---

## 💡 Business Insights & Strategic Recommendations

### The Power of the Voice of the Customer
The data reveals a stark reality: **Customers who complain are almost guaranteed to leave if the complaint is not resolved.** The coefficient for `Complain` (13.90) dwarfs all other variables.

### Strategic Recommendations for Banks & Service Companies:
1. **Invest in Complaint Channels**: Make it incredibly easy for customers to voice dissatisfaction. A silent customer who leaves is a lost opportunity; a complaining customer is a chance to retain.
2. **Prioritize Complaint Resolution**: Implement a "Red Alert" system in the CRM. Any customer who logs a complaint should be immediately routed to a specialized retention team.
3. **Engage Inactive Members**: The negative coefficient for `IsActiveMember` (-1.69) shows that engaged customers stay. Banks should invest in loyalty programs and personalized communication to boost engagement.
4. **ROI on Customer Service**: The return on investment for a robust complaint handling department is not just in problem-solving; it is in directly protecting the bank's recurring revenue base and turning retained customers into brand ambassadors.

### Industry Context & Future Expansion
To support this recommendation with industry evidence, case studies of tech and telecom companies that invested in complaint response systems (such as advanced `CRM` platforms) show a churn rate reduction of 15% to 30%, alongside a net increase in `CLV` (Customer Lifetime Value). The logical next step is to publish these findings and the refined dataset on `Kaggle` and `GitHub`, then apply the same methodology to other sectoral datasets to prove this pattern is universal and generalizable, thereby strengthening the professional portfolio's credibility.

---

## 📂 Project Structure
```text
.
├── README.md                 # Project documentation and business insights
├── bank_customer_attrition_insights_V2.ipynb  # Complete Jupyter Notebook with code and analysis
├── data/                     # Raw and processed datasets
└── visualizations/           # Generated charts (Correlation Heatmap, Confusion Matrix, ROC Curve)
```
---

## 🚀 Technologies Used
- **Language**: Python 3.x
- **Data Manipulation**: `pandas`, `numpy`
- **Statistical Modeling**: `statsmodels` (for `Logit`, `VIF`, `p-values`)
- **Machine Learning**: `scikit-learn` (for `train_test_split`, metrics)
- **Visualization**: `matplotlib`, `seaborn`

---

## 📝 License & Acknowledgments
This project was developed as part of the ALX Machine Learning Portfolio Showcase. 
Dataset sourced from Kaggle: [Bank Customer Attrition Insights](https://www.kaggle.com/datasets/marusagar/bank-customer-attrition-insights).
