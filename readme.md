# **Project README: Advanced Credit Card Fraud Detection & Risk Scoring System**

## **Project Overview**

This project provides an end-to-end analytical framework for identifying fraudulent credit card transactions within a highly imbalanced dataset (0.17% fraud rate). By integrating **SQL data profiling**, **Python machine learning**, and **interactive data visualization**, the system transforms raw transaction data into a prioritized **Risk Scoring Engine**. The final model achieves an **85.57% Fraud Capture Rate**, successfully isolating suspicious activity while minimizing operational noise.

---

## **Repository Structure**

* **`/SQL_Scripts`**: Contains queries for data auditing, outlier detection, and temporal binning.
* **`/Python_Notebooks`**: Jupyter notebooks covering EDA, feature engineering, and Isolation Forest modeling.
* **`/Dashboard`**: High-resolution image and design specifications for the Fraud Monitoring Dashboard.
* **`/Data`**: Project schema and final processed dataset (`fraud_analysis_final.csv`).

---

## **1. Data Foundation & Auditing (SQL)**

The project begins with a rigorous audit of the 284,807 transactions using SQL to establish a baseline for the model.

* **Class Imbalance Profiling**: SQL aggregations calculated the precise fraud percentage () to guide the choice of evaluation metrics (Recall/Precision over Accuracy).
* **Outlier Detection**: Using `PERCENTILE_CONT(0.95)`, we identified high-value transactions that deviate significantly from the norm, flagging them for deeper behavioral analysis.
* **Temporal Binning**: Raw `Time` data (seconds) was transformed into a 24-hour cycle using modular arithmetic to identify high-risk time windows.

---

## **2. Feature Engineering & Preprocessing (Python)**

Raw data was enriched with analyst-focused features to improve the signal-to-noise ratio:

* **Behavioral Velocity**: Implemented a **10-period rolling window** to calculate the mean and standard deviation of transaction amounts, detecting sudden "spending sprees."
* **Amount Segmentation**: Transactions were bucketed into six categories (from "Very Low" to "Extreme") to analyze fraud intensity across different ticket sizes.
* **Time Normalization**: Engineered an `Hour` feature and applied **MinMaxScaler** to ensure that time and amount were on the same scale as the PCA-transformed variables ().
* **Safe Handling**: Implemented robust NaN handling and numeric-only data cleaning to ensure pipeline stability.

---

## **3. Anomaly Detection Engine**

The core of the detection system is the **Isolation Forest** algorithm.

* **Unsupervised Logic**: Unlike standard classifiers, the Isolation Forest isolates anomalies by randomly splitting features. Fraudulent cases are isolated much faster than legitimate ones due to their distinct characteristics.
* **Continuous Risk Scoring**: The model generates a `Risk_Score` for every transaction. This allows the business to rank transactions from most to least suspicious.
* **Statistical Backstopping**: We combined the ML score with **Z-Scores** and **IQR** anomalies to create a "Final Risk Flag," reducing the likelihood of single-source errors.

---

## **4. Dashboard & Business Insights**

The final dashboard translates complex technical results into actionable business intelligence:

* **Key KPIs**: Real-time tracking of Total Transactions (285K), Average Fraud Amount ($122.21), and Fraud Capture % (85.57%).
* **The Early Morning Spike**: Visualization of fraud rates by hour revealed a massive spike at **Hour 2 (1.71%)**, identifying a critical window for automated security triggers.
* **Risk Bucket Analysis**: Bar charts prove that the Isolation Forest successfully concentrates fraud into the highest risk deciles, allowing investigators to focus on the top 10% of flags.

---

## **5. Results & Performance**

* **Recall (Fraud Capture)**: 85.57%
* **Average Fraud Value**: $122.21 per incident.
* **Top Risk Decile Concentration**: Over 80% of fraud cases are captured within the top 20% of risk-scored transactions.

---

## **6. How to Use This Project**

1. **Run SQL Scripts**: Execute the scripts in your database to profile the class imbalance and identify initial outliers.
2. **Process Python Notebooks**: Run the preprocessing and modeling blocks to generate the `Risk_Score` and `Anomaly_Flag`.
3. **Analyze the Dashboard**: Use the visual insights to determine the best thresholds for "Step-up Authentication" (e.g., blocking high-value transactions during Hour 2).

---

## **7. Future Enhancements**

* **Live API Integration**: Deploying the Python scoring logic as a real-time microservice.
* **Hybrid Modeling**: Combining the unsupervised Isolation Forest with a supervised XGBoost model for even higher precision.
* **Real-time Retraining**: Implementing a feedback loop where manual review outcomes are used to retrain the model.

---

**Project Developed by:** [Twarit Nigam]

**Tools used:** SQL, Python (Pandas, Scikit-Learn, Seaborn), Dashboarding Software.
