# Telco Customer Churn Analysis - SQL & Power BI

## 📌 Project Overview

This project analyzes customer churn in a Telco company using SQL Server and Power BI.  
The goal of this analysis is to identify customer segments with the highest churn risk and provide business recommendations to reduce churn.

## 🎯 Objectives

- Analyze overall customer churn rate
- Identify churn patterns based on contract type
- Analyze churn by internet service
- Analyze churn by customer support services
- Analyze churn by demographic factors
- Build an interactive Power BI dashboard

## 🛠 Tools Used

- SQL Server Management Studio (SSMS)
- Microsoft SQL Server
- Power BI
- DAX
- Excel / CSV Dataset

## 📂 Dataset

The dataset contains customer information such as:

- Customer ID
- Gender
- Senior Citizen
- Partner
- Dependents
- Tenure
- Internet Service
- Tech Support
- Online Security
- Contract
- Monthly Charges
- Churn

## 📊 Key Metrics

| Metric | Value |
|---|---:|
| Total Customers | 7.043K |
| Churned Customers | 1.87K |
| Retained Customers | 5.17K |
| Churn Rate | 26.54% |

## 🔍 SQL Analysis

The SQL analysis was used to calculate:

- Total customers
- Churned customers
- Retained customers
- Overall churn rate
- Churn rate by contract
- Churn rate by internet service
- Churn rate by tech support
- Churn rate by online security
- Churn rate by monthly charges group

## 📈 Power BI Dashboard

The Power BI dashboard contains:

- KPI cards for total customers, churned customers, retained customers, and churn rate
- Churn distribution donut chart
- Churn rate by contract
- Churn rate by internet service
- Churn rate by tech support
- Churn rate by online security
- Churn rate by senior citizen status
- Churn rate by monthly charges group

## 💡 Key Insights

1. The overall churn rate is 26.54%.
2. Month-to-month contract customers have the highest churn rate at 42.71%.
3. Fiber optic users have the highest churn rate among internet service types at 41.89%.
4. Customers without Tech Support have a much higher churn rate.
5. Customers without Online Security are more likely to churn.
6. Senior Citizens have a higher churn rate compared to Non Senior Citizens.
7. Customers with medium and high monthly charges tend to have higher churn rates.

## ✅ Business Recommendations

- Offer promotions or incentives to Month-to-month customers to upgrade to yearly contracts.
- Improve customer experience for Fiber Optic users.
- Promote Tech Support and Online Security services to reduce churn risk.
- Create targeted retention campaigns for Senior Citizen customers.
- Monitor customers with medium to high monthly charges more closely.

## 📷 Dashboard Preview

![Dashboard Preview](Images/dashboard.jpeg)

## 📁 Repository Structure

```text
Telco-Customer-Churn-Analysis/
│
├── data/
│   └── TelcoCustomerChurn.csv
│
├── sql/
│   └── churn_analysis.sql
│
├── powerbi/
│   └── Telco_Churn_Dashboard.pbix
│
├── images/
│   └── dashboard.png
│
└── README.md
