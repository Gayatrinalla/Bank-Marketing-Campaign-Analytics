# 🏦 AI-Powered Bank Marketing Campaign Analytics & Subscription Prediction

## 📌 Project Overview

An end-to-end Data Analytics and Machine Learning project that analyzes bank marketing campaigns, explores customer subscription patterns, and predicts the likelihood of customers subscribing to a term deposit.

The project combines **SQL, Python, Power BI, Machine Learning, and Streamlit** to transform historical campaign data into meaningful business insights and an interactive prediction application.

## 🎯 Project Objectives

- Analyze historical bank marketing campaign data using SQL.
- Identify customer segments and factors associated with term deposit subscriptions.
- Build interactive Power BI dashboards to monitor campaign performance.
- Develop machine learning models to predict customer subscription likelihood.
- Address class imbalance using SMOTENC during model training.
- Deploy the selected Random Forest model through a Streamlit application.
- Provide data-driven insights to support marketing campaign decisions.

## 📊 Dataset Overview

**Source:** UCI Machine Learning Repository – Bank Marketing Dataset

The project uses historical direct marketing campaign data from a Portuguese banking institution.

| Description | Details |
|---|---|
| Original Records | 41,188 |
| Records After Duplicate Removal | 41,176 |
| Original Columns | 21 |
| Target Variable | `y` |
| Target Classes | `yes`, `no` |
| Subscribers (`yes`) | 4,639 (11.27%) |
| Non-Subscribers (`no`) | 36,537 (88.73%) |

**Data Preparation:**
- Removed 12 duplicate records.
- Prepared data for analysis and modeling.
- Created additional features for customer and campaign analysis.
- Handled class imbalance during model training.

## 🛠️ Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Python | Data cleaning, EDA and machine learning |
| Pandas & NumPy | Data manipulation and preprocessing |
| Matplotlib & Seaborn | Exploratory data visualization |
| MySQL | Data querying and SQL analysis |
| Power BI | Interactive dashboards and business reporting |
| DAX | Measures and calculated metrics |
| Scikit-learn | Machine learning and model evaluation |
| SMOTENC | Handling class imbalance |
| Random Forest | Subscription prediction |
| Streamlit | Interactive prediction application |
| Joblib | Saving and loading the trained model |
| Google Colab | Model development and experimentation |
| VS Code | Application development |

## 🗄️ SQL Analysis

Used MySQL to perform structured analysis of bank marketing campaign data and identify patterns in customer subscriptions.

**Key Analysis Areas:**
- Customer subscription distribution.
- Subscription rates across different occupations.
- Campaign performance by month.
- Subscription patterns by contact method.
- Previous campaign outcomes and their relationship with current subscriptions.
- Customer age group and education-level analysis.
- Campaign contact frequency and subscription outcomes.
- Ranking and comparison of customer segments.

**Key Findings:**
- Overall subscription rate: 11.27%.
- Cellular contact showed a higher subscription rate (14.74%) than telephone contact (5.23%).
- Customers with a successful previous campaign outcome had a subscription rate of 65.11%.
- Student and retired customer groups showed relatively higher subscription rates than several other occupation groups.

These findings represent observed patterns in the historical dataset and do not establish causation.

## 📈 Power BI Dashboards

Developed a two-page interactive Power BI report to explore campaign performance and customer subscription patterns.

### Page 1: Campaign Overview

**Key Visualizations:**
- Monthly Subscription Rate Analysis.
- Subscription Rate by Customer Occupation.
- Subscription Rate by Contact Method.
- Subscription Rate by Previous Campaign Outcome.

**Interactive Filters:**
- Month
- Customer Occupation
- Contact Method

### Page 2: Customer & Campaign Insights

**Key Visualizations:**
- Subscription Rate by Age Group.
- Subscription Rate by Education Level.
- Subscription Rate by Marital Status.
- Average Campaign Contacts by Subscription Outcome.

**Interactive Filters:**
- Month
- Age Group

### Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Total Customers | 41,176 |
| Total Subscribers | 4,639 |
| Subscription Rate | 11.27% |
| Non-Subscribers | 36,537 |

The dashboards include interactive slicers, data labels, and customer segmentation to support campaign performance analysis.

## 🤖 Machine Learning – Subscription Prediction

Developed machine learning models to predict whether a customer is likely to subscribe to a bank term deposit.

### Model Development Workflow

1. Prepared the cleaned dataset and separated features from the target variable.
2. Excluded `duration` from model predictors to prevent data leakage because call duration is known only after the call.
3. Engineered a `previously_contacted` feature from the `pdays` column.
4. Applied stratified training, validation, and test splits.
5. Used SMOTENC on the training subset to address class imbalance.
6. Trained and evaluated Logistic Regression and Random Forest models.
7. Tuned classification thresholds using validation data.
8. Evaluated final model performance on an untouched test set.

### Model Performance Comparison

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| Accuracy | 88.40% | 88.25% |
| Precision | 48.60% | 48.18% |
| Recall | 50.43% | 57.00% |
| F1-Score | 49.50% | 52.22% |
| ROC-AUC | 79.94% | 81.34% |

### Final Model Selection

**Selected Model:** Random Forest

- Decision Threshold: 0.6258 (62.58%)
- Test Accuracy: 88.25%
- Test Precision: 48.18%
- Test Recall: 57.00%
- Test F1-Score: 52.22%
- Test ROC-AUC: 81.34%

Random Forest was selected because it achieved better recall, F1-score, and ROC-AUC than Logistic Regression on the test set.

The model provides probability estimates to support customer prioritization. Predictions are estimates, not guarantees of subscription.

## 🚀 Streamlit Application

Built an interactive Streamlit application that integrates the trained Random Forest model to predict customer subscription likelihood.

### Application Features

- Interactive customer information input form.
- Customer demographics and financial information.
- Marketing campaign and economic indicator inputs.
- Real-time subscription probability prediction.
- Decision threshold comparison.
- YES / NO prediction with business interpretation.
- Prediction history tracking.
- Prediction history visualization.
- CSV export of prediction history.
- Clear prediction history functionality.

### Sample Prediction

| Metric | Value |
|---|---:|
| Predicted Subscription Probability | 63.37% |
| Decision Threshold | 62.58% |
| Prediction | YES |

The application compares the predicted probability against the selected decision threshold to generate a classification.

**Note:** The prediction is a model estimate and does not guarantee that a customer will subscribe.

## 🖼️ Dashboard Screenshots

### Campaign Overview
![Campaign Overview](Dashboard%20Screenshots/campaign_overview.png)

### Customer & Campaign Insights
![Customer & Campaign Insights](Dashboard%20Screenshots/customer_campaign_insights.png)

### Streamlit Application

The interactive Streamlit application allows users to enter customer details, generate predictions, and review prediction history.

To explore the application, follow the setup instructions below.

## 📁 Project Structure

```text
Bank_Marketing_AI_Analytics/
│
├── App/
│   ├── app.py
│   ├── bank_marketing_rf_bundle.joblib
│   ├── requirements.txt
│   └── .gitignore
│
├── Data/
│
├── SQL/
│
├── Dashboard Screenshots/
│   ├── campaign_overview.png
│   └── customer_campaign_insights.png
│
├── Bank_Marketing_Campaign_Analytics.pbix
│
└── README.md
```

The project is organized into separate folders for data, SQL analysis, dashboard screenshots, and the Streamlit application.

The local virtual environment is excluded from version control.

## ⚙️ Installation & Usage

### 1. Clone the Repository

```bash
git clone https://github.com/Gayatrinalla/Bank-Marketing-Campaign-Analytics.git
cd Bank-Marketing-Campaign-Analytics
```

### 2. Navigate to the Application Folder

```bash
cd App
```

### 3. Create a Virtual Environment

```bash
python -m venv venv
```

### 4. Activate the Virtual Environment

**Windows:**
```bash
venv\Scripts\activate
```

### 5. Install Dependencies

```bash
pip install -r requirements.txt
```

### 6. Run the Streamlit Application

```bash
streamlit run app.py
```

The application will open in your default web browser.

## ⚠️ Limitations

- Predictions are based on historical bank marketing campaign data and may not reflect future customer behavior.
- Model predictions are probability estimates, not guaranteed outcomes.
- The dataset contains an imbalanced target variable, which may affect prediction performance.
- Economic indicators and campaign patterns may change over time, potentially affecting model performance.
- Feature importance indicates predictive relationships and does not establish causation.
- The application is designed as a decision-support tool and does not automatically contact customers.

## 🏁 Conclusion

This project demonstrates an end-to-end approach to bank marketing campaign analytics by combining SQL-based data analysis, interactive Power BI dashboards, and machine learning.

The Random Forest model achieved an F1-score of 52.22% and ROC-AUC of 81.34% on the test dataset. The Streamlit application makes the model accessible through an interactive prediction interface.

Overall, this project showcases practical skills in data analytics, business intelligence, machine learning, and application development.

## 👩‍💻 Author

**Gayatri Sai Lakshmi Nalla**

- LinkedIn: [Connect with me](https://www.linkedin.com/in/gayatri-sai-lakshmi-nalla-3a75b5280/)
- GitHub: [View my GitHub profile](https://github.com/Gayatrinalla)
