# 🍔 Food Delivery Service Efficiency Analysis (R Project)

This project analyzes the efficiency of a food delivery service using real-world data to identify the key factors behind late deliveries and customer dissatisfaction.  
The analysis was conducted using **R** and presented through an **interactive R Shiny dashboard** to make insights accessible to non-technical users.

---

## 🎯 Project Objective
Food delivery companies often suffer financial losses and customer complaints due to late deliveries.  
The goal of this project is to uncover hidden patterns and operational weaknesses that lead to delays and provide **data-driven recommendations** to improve delivery performance.

---

## 🛠️ Tools & Technologies
- **R Programming Language**
- **R Studio**
- **R Shiny** (Interactive Dashboard)
- **Apriori Algorithm**
- **K-Means Clustering**
- **Data Visualization (EDA)**

---

## 📊 Key Components

### 🔹 Data Preparation & Cleaning
- Removed missing values and inconsistencies
- Fixed data types for numerical and categorical variables
- Calculated delivery speed (km/h)
- Created a **Late Delivery** indicator based on a 45-minute threshold
- Handled extreme outliers to ensure accurate analysis

---

### 🔹 Exploratory Data Analysis (EDA)
- Analyzed delivery time distribution and distance patterns
- Studied the impact of:
  - Vehicle type
  - Traffic level
  - Weather conditions
  - Time of day
- Discovered a strong negative relationship between delivery time and customer ratings

---

### 🔹 Association Rule Mining (Apriori)
- Identified hidden patterns behind delayed deliveries
- Discovered high-confidence rules linking:
  - Long distances + bike usage
  - Adverse weather conditions
  - Specific delivery time thresholds (e.g. 79 minutes)  
- Enabled early prediction of late deliveries before dispatch

---

### 🔹 K-Means Clustering
Segmented delivery orders into three meaningful clusters:
- **Fast & Nearby** (Efficient and profitable orders)
- **Slow & Distant** (High-risk, almost guaranteed delays)
- **Medium Distance / Moderate Risk** (Optimization opportunity)

---

## 🖥️ Interactive R Shiny Dashboard
- CSV file upload
- Automated data cleaning
- Adjustable parameters for:
  - K-Means clusters
  - Apriori support & confidence
- Interactive visualizations and tables
- Acts as a **Decision Support System (DSS)** for managers

---

## ✅ Key Insights
- Bikes are unsuitable for long-distance deliveries
- Scooters provide the fastest and most consistent performance
- High traffic and bad weather significantly increase delay risk
- Delivery delays are **systematic**, not random

---

## 📌 Learning Outcomes
- Practical experience with data analysis using R
- Hands-on work with clustering and association rules
- Building interactive analytics tools with R Shiny
- Translating data insights into real business recommendations
