# Portfolio Project – SaaS CloudFlow Customer Retention & Churn Analysis

An end-to-end data analytics project focused on understanding customer churn, subscription retention, revenue performance, customer segmentation, payment behaviour and support operations for a fictional SaaS company named **CloudFlow**.

**Project Type:** End-to-End Data Analytics / Business Intelligence  
**Business Domain:** SaaS / Subscription-Based Business  
**Tools:** SQL Server | Python | Power BI | DAX  
**Dataset:** Synthetic / Simulated

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Business Background](#2-business-background)
3. [Business Problem](#3-business-problem)
4. [Project Objectives](#4-project-objectives)
5. [Project Folder Structure](#5-project-folder-structure)
6. [Key Business Questions](#6-key-business-questions)
7. [Tools & Technologies](#7-tools--technologies)
8. [Dataset Description](#8-dataset-description)
9. [Project Workflow](#9-project-workflow)
10. [SQL Analysis](#10-sql-analysis)
11. [Python Analysis](#11-python-analysis)
12. [Power BI Dashboard](#12-power-bi-dashboard)
13. [Key Performance Indicators](#13-key-performance-indicators)
14. [Key Business Insights](#14-key-business-insights)
15. [Business Recommendations](#15-business-recommendations)
16. [How to Run This Project](#16-how-to-run-this-project)
17. [Limitations & Assumptions](#17-limitations--assumptions)
18. [Future Improvements](#18-future-improvements)
19. [Conclusion](#19-conclusion)

---

## 1. Project Overview

**CloudFlow – SaaS Customer Retention & Churn Analysis** is an end-to-end data analytics project designed to analyze the business performance of a fictional subscription-based Software-as-a-Service (SaaS) company.

The project uses SQL Server, Python and Power BI to transform raw business data into meaningful insights that can support data-driven decision-making.

The analysis covers customer behaviour, subscription cancellations, retention patterns, revenue trends, payment performance, customer segmentation, product engagement, marketing campaign performance and customer support operations.

The project follows a complete analytics workflow, beginning with database preparation and data cleaning, followed by exploratory data analysis, business analysis, KPI development and interactive dashboard creation.

**Project Status:** Analysis completed; dashboard and documentation prepared for final review.

## 2. Business Background

CloudFlow is a fictional cloud-based project management software company that provides subscription-based services to individuals, startups and enterprise customers.

The company offers three subscription plans:

- **Basic:** Essential project management features.
- **Professional:** Advanced tools and additional functionality.
- **Enterprise:** Comprehensive features for larger organizations.

Customers can choose between monthly and annual billing cycles.

CloudFlow also provides customer support through email and live chat and runs marketing campaigns to attract, engage and retain customers.

As the business grows, understanding customer behaviour, subscription cancellations, revenue generation and customer satisfaction becomes increasingly important.

This project analyzes these business areas using historical simulated data.

## 3. Business Problem

CloudFlow needs better visibility into its customer and business performance.

The business wants to understand:

- Why customers cancel their subscriptions.
- Which subscription plans and billing cycles experience higher churn.
- Which customer segments contribute the most revenue.
- How payment failures and refunds affect payment performance.
- Whether product engagement differs between active and cancelled subscribers.
- How effectively customer support tickets are resolved.
- How marketing campaigns perform in terms of customer interactions and conversions.

The objective is to identify patterns, understand business performance and provide actionable recommendations to improve customer retention and operational efficiency.

## 4. Project Objectives

The main objectives of this project are:

1. Analyze customer and subscription data to understand customer behaviour.
2. Calculate churn and retention indicators.
3. Identify customer segments with higher cancellation rates.
4. Analyze revenue trends across subscription plans, billing cycles and customer segments.
5. Evaluate payment success, failure and refund patterns.
6. Perform customer segmentation using RFM analysis.
7. Explore relationships between product engagement and subscription status.
8. Analyze customer support performance and satisfaction.
9. Evaluate marketing campaign interactions and conversion activity.
10. Build an interactive Power BI dashboard to communicate business insights.

## 5. Project Folder Structure

The repository is organized into separate folders for SQL scripts, Python notebooks, Power BI reports, datasets, dashboard screenshots and project documentation.

```text
Data-Analytics-CloudFlow/
│
├── SQL/
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Validation.sql
│   ├── 03_Primary_Foreign_Keys.sql
│   ├── 04_Data_Cleaning.sql
│   └── 05_Exploratory_Data_Analysis.sql
│
├── Python/
│   ├── 01_Customers_EDA.ipynb
│   ├── 02_Subscriptions_EDA.ipynb
│   ├── 03_Payments_EDA.ipynb
│   ├── 04_Support_Tickets_EDA.ipynb
│   ├── 05_Marketing_Campaigns_EDA.ipynb
│   ├── 06_Subscription_Events_EDA.ipynb
│   ├── 07_Campaign_Interactions_EDA.ipynb
│   ├── 08_Product_Usage_EDA.ipynb
│   ├── 09_Churn_Retention_Analysis.ipynb
│   ├── 10_Revenue_Analysis.ipynb
│   └── 11_Customer_Segmentation.ipynb
│
├── PowerBI/
│   └── CloudFlow_SaaS_Churn_Analysis.pbix
│
├── Dataset/
│
├── Images/
│   ├── Executive_Overview.png
│   ├── Churn_Retention.png
│   ├── Revenue_Payments.png
│   └── Customer_Support.png
│
├── Documentation/
│   └── CloudFlow_Updated_Business_Requirements_Document_v2.0.pdf
│
├── README.md
└── .gitignore
```

*The structure represents the intended repository organization. Include only files and folders that are actually present and safe to publish.*

## 6. Key Business Questions

The analysis aims to answer the following business questions.

### Customer & Subscription Analysis
- How many customers and subscriptions does CloudFlow have?
- What is the distribution of active, cancelled and paused subscriptions?
- Which subscription plans have the highest cancellation rates?
- Do monthly subscribers cancel more frequently than annual subscribers?
- Which customer segments have higher churn?

### Revenue & Payment Analysis
- What is the total successful-payment revenue?
- How does revenue change over time?
- Which subscription plan generates the highest revenue?
- Which customer segment contributes the most revenue?
- What percentage of payments are successful, failed or refunded?
- How much revenue is refunded?

### Customer Segmentation
- Which customer segments contribute the most revenue?
- Who are the high-value, medium-value and low-value customers?
- How does product engagement differ across customer groups?

### Customer Support
- How many support tickets are received?
- What percentage of tickets are resolved?
- What is the average ticket resolution time?
- What satisfaction ratings do customers provide?

### Marketing Campaign Analysis
- How many campaign interactions and conversions are recorded?
- What is the overall interaction-level conversion rate?
- How do campaign channels compare?

## 7. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft SQL Server | Database creation, data validation, cleaning and SQL analysis |
| SQL Server Management Studio (SSMS) | Database management and query execution |
| Python | Exploratory data analysis and business analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Python analysis environment |
| Microsoft Power BI | Interactive dashboards and reporting |
| DAX | KPI and business measure calculations |
| Git & GitHub | Version control and project documentation |

## 8. Dataset Description

The project uses eight interconnected synthetic datasets representing different areas of CloudFlow's business operations.

| Dataset | Description |
|---|---|
| Customers | Customer details, segments and signup information |
| Subscriptions | Subscription plans, billing cycles, statuses and cancellation details |
| Payments | Payment transactions, amounts, dates, methods and statuses |
| Support Tickets | Customer complaints, ticket statuses, resolution times and satisfaction ratings |
| Marketing Campaigns | Campaign information, channels and campaign budgets |
| Subscription Events | Subscription lifecycle events and changes |
| Campaign Interactions | Customer interactions, opens, clicks and conversions |
| Product Usage | Login activity, active minutes, projects, tasks and feature usage |

### Dataset Overview

| Dataset | Records |
|---|---:|
| Customers | 10,000 |
| Subscriptions | 10,195 |
| Payments | 95,409 |
| Support Tickets | 13,980 |
| Marketing Campaigns | 12 |
| Campaign Interactions | 10,128 |
| Product Usage | 128,374 |
| Subscription Events | 6,263 |

**Note:** These figures represent the project dataset and its current analysis scope.

## 9. Project Workflow

The project follows a structured end-to-end analytics process.

1. **Business Understanding:** Defined the business scenario, objectives, requirements and key business questions.
2. **Database Setup:** Created the SQL Server database and imported the datasets.
3. **Data Validation:** Checked data quality, record counts, identifiers and relationships.
4. **Data Cleaning:** Prepared the data for analysis and reporting.
5. **SQL Analysis:** Explored business data and calculated important metrics.
6. **Python EDA:** Performed exploratory analysis across all eight datasets.
7. **Business Analysis:** Conducted churn, revenue and customer segmentation analysis.
8. **Power BI Development:** Built data relationships, DAX measures and interactive dashboard pages.
9. **Insights & Recommendations:** Interpreted the results and identified potential business improvements.

## 10. SQL Analysis

SQL Server was used for database preparation, data validation, data cleaning, relationship management and exploratory analysis.

### SQL Implementation

- Database and table setup.
- Primary key identification.
- Foreign key creation.
- Duplicate and missing-value checks.
- Data validation.
- Data cleaning.
- Exploratory data analysis.
- Business-focused SQL queries.

### SQL Scripts

| Script | Description |
|---|---|
| `01_Database_Setup.sql` | Database setup and table preparation |
| `02_Data_Validation.sql` | Data quality and validation checks |
| `03_Primary_Foreign_Keys.sql` | Primary and foreign key implementation |
| `04_Data_Cleaning.sql` | Data cleaning operations |
| `05_Exploratory_Data_Analysis.sql` | Exploratory and business analysis queries |

## 11. Python Analysis

Python was used to perform detailed exploratory data analysis and investigate business patterns.

**Libraries used:** Pandas, NumPy, Matplotlib and Seaborn.

### A. Exploratory Data Analysis

Eight datasets were analyzed individually:

1. Customers EDA
2. Subscriptions EDA
3. Payments EDA
4. Support Tickets EDA
5. Marketing Campaigns EDA
6. Subscription Events EDA
7. Campaign Interactions EDA
8. Product Usage EDA

The analysis included:

- Dataset structure and data types.
- Missing-value analysis.
- Duplicate checks.
- Descriptive statistics.
- Distribution analysis.
- Grouped analysis.
- Trend analysis.
- Data visualizations.

### B. Focused Business Analysis

Three dedicated notebooks were developed.

**09 – Churn & Retention Analysis**

- Overall subscription churn and retention.
- Churn by subscription plan.
- Churn by billing cycle.
- Churn by customer segment.
- Cancellation reason analysis.
- Subscription cancellation trends.
- Product engagement comparison by subscription status.

**10 – Revenue Analysis**

- Total successful-payment revenue.
- Yearly revenue trends.
- Revenue by subscription plan.
- Revenue by billing cycle.
- Revenue by customer segment.
- Payment method analysis.
- Refund and payment status analysis.

**11 – Customer Segmentation**

- Customer-level revenue analysis.
- Recency, Frequency and Monetary (RFM) analysis.
- RFM scoring.
- Customer classification.
- High-value, medium-value and low-value customer identification.
- Segment-level business insights.

## 12. Power BI Dashboard

An interactive four-page Power BI dashboard was developed to present the project's findings.

The report uses a consistent dark navy and charcoal theme, a left-side navigation panel, purple and blue KPI cards, compact visual panels and interactive navigation.

### Page 1 – Executive Overview

Provides a high-level summary of CloudFlow's business performance.

**Key visuals:**
- Total customers.
- Total revenue.
- Churn rate.
- Retention rate.
- Active subscriptions.
- Monthly revenue trend.
- Subscription status.
- Revenue by subscription plan.
- Revenue by customer segment.

![Executive Overview Dashboard](Images/Executive_Overview.png)

### Page 2 – Churn & Retention

Focuses on customer retention and subscription cancellation patterns.

**Key visuals:**
- Total subscriptions.
- Cancelled subscriptions.
- Churn and retention rates.
- Active subscriptions.
- Monthly cancellations trend.
- Churn rate by billing cycle.
- Subscription status distribution.
- Churn rate by customer segment.
- Churn rate by plan and billing cycle.

<img width="883" height="494" alt="image" src="https://github.com/user-attachments/assets/f9230e13-a3a5-4b9a-8af6-049b1f87e465" />

### Page 3 – Revenue & Payments

Analyzes revenue generation and payment performance.

**Key visuals:**
- Total revenue.
- Average revenue per payment.
- Total refund amount.
- Payment success rate.
- Failed payments.
- Monthly revenue trend.
- Subscription status by billing cycle.
- Payment status distribution.
- Revenue contribution by subscription plan.
- Revenue by customer segment.

<img width="884" height="494" alt="image" src="https://github.com/user-attachments/assets/7394ba2c-2e70-4105-a352-4d2a637a8e7c" />


### Page 4 – Customer & Support Insights

Focuses on customer composition, satisfaction and support operations.

**Key visuals:**
- Total customers.
- Total support tickets.
- Resolved tickets.
- Average resolution time.
- Average customer satisfaction.
- Customer distribution by segment.
- Satisfaction rating distribution.
- Ticket resolution performance.
- Support workload and customer engagement analysis.

<img width="880" height="495" alt="image" src="https://github.com/user-attachments/assets/9d73d571-da83-4390-9789-7c97d74226b7" />


## 13. Key Performance Indicators

The following KPIs were calculated in the project.

| KPI | Project Result |
|---|---:|
| Total Customers | 10,000 |
| Total Subscriptions | 10,195 |
| Cancelled Subscriptions | 3,440 |
| Churn Rate (snapshot) | 33.74% |
| Retention Rate (project measure) | 66.26% |
| Active Subscriptions | 6,602 |
| Total Successful-Payment Revenue | ₹171,965,270.25 |
| Average Revenue per Payment | ₹1,915.04 |
| Total Refund Amount | ₹3,117,084.80 |
| Payment Success Rate | 94.12% |
| Payment Failure Rate | 4.37% |
| Refund Rate | 1.51% |
| Total Support Tickets | 13,980 |
| Ticket Resolution Rate | 82.44% |
| Average Resolution Time | 28.41 hours |
| Campaign Conversion Rate | 3.53% |

**Calculation note:** The dashboard churn rate is calculated as cancelled subscriptions divided by total subscription records. The project retention measure treats active and paused subscriptions as retained. These are snapshot indicators, not formal period-based cohort churn and retention rates.

## 14. Key Business Insights

### A. Churn & Retention Insights

- Overall subscription cancellation share is 33.74%.
- The Basic plan has the highest observed churn rate at 39.17%.
- Monthly subscriptions have a higher churn rate (38.08%) than annual subscriptions (22.52%).
- Individual customers have the highest observed segment churn at 36.09%.
- Price, technical issues and low usage are among the most frequently recorded cancellation reasons.

### B. Revenue Insights

- Total successful-payment revenue is approximately ₹171.97 million.
- Enterprise subscriptions contribute the highest revenue at approximately ₹81.09 million.
- Individual customers contribute approximately ₹92.60 million in revenue.
- Monthly billing contributes approximately ₹113.77 million.
- Revenue increased across the reported years, although 2026 contains January–October data only.

### C. Customer Segmentation Insights

RFM analysis classified customers into three groups:

| Customer Category | Customers | Percentage | Average Revenue |
|---|---:|---:|---:|
| High Value | 1,109 | 11.22% | ₹43,549.41 |
| Medium Value | 6,549 | 66.23% | ₹17,524.78 |
| Low Value | 2,230 | 22.55% | ₹3,990.67 |

Medium-value customers represent the largest group, while high-value customers generate the highest average revenue.

### D. Product Engagement Insights

Active subscribers show higher average product engagement than cancelled subscribers.

| Engagement Metric | Active | Cancelled |
|---|---:|---:|
| Average Logins | 8.99 | 4.13 |
| Active Minutes | 143.62 | 66.00 |
| Projects | 2.00 | 1.00 |
| Tasks | 8.00 | 4.00 |
| Features Used | 3.99 | 1.99 |

This indicates an association between higher product engagement and active subscription status in the project dataset.

### E. Customer Support Insights

- 13,980 support tickets were recorded.
- 11,525 tickets were resolved.
- The ticket resolution rate is 82.44%.
- Average ticket resolution time in Power BI is 28.41 hours.
- Satisfaction averages differ slightly between the Python and Power BI calculations and require final reconciliation.

### F. Marketing Campaign Insights

- 12 marketing campaigns were recorded.
- 10,128 campaign interactions were analyzed.
- 358 conversions were recorded.
- The interaction-level conversion rate is 3.53%.

## 15. Business Recommendations

Based on the observed patterns in the project dataset, the following recommendations are proposed.

1. **Improve Basic Plan Retention:** Investigate pricing, feature limitations and customer expectations for Basic subscribers.
2. **Strengthen Monthly Subscriber Retention:** Review monthly subscription cancellations and explore suitable retention initiatives.
3. **Improve Product Onboarding:** Encourage customers to use more product features through onboarding guidance and engagement campaigns.
4. **Focus on High-Value Customers:** Develop retention strategies for customers with higher historical revenue and engagement.
5. **Improve Payment Reliability:** Monitor failed transactions and investigate payment friction across payment methods.
6. **Enhance Customer Support:** Monitor unresolved tickets and improve support response and resolution processes.
7. **Improve Campaign Tracking:** Validate campaign event sequences and strengthen conversion attribution.

These recommendations are based on synthetic data and should be validated with real business information before implementation.

## 16. How to Run This Project

Follow these steps to explore and reproduce the analysis.

### Step 1 – Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/Data-Analytics-CloudFlow.git
```

Replace `YOUR-USERNAME` with your GitHub username.

### Step 2 – SQL Server

- Open SQL Server Management Studio.
- Connect to your SQL Server instance.
- Execute the SQL scripts in the appropriate sequence.
- Review the database tables and relationships.

### Step 3 – Python

- Install Python and Jupyter Notebook.
- Install the required libraries.

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

- Open the notebooks inside the Python folder.
- Run the EDA and business analysis notebooks.

### Step 4 – Power BI

- Open `CloudFlow_SaaS_Churn_Analysis.pbix` using Power BI Desktop.
- Configure the SQL Server connection if you want to refresh the source data.
- Explore the four dashboard pages and interact with the report.

## 17. Limitations & Assumptions

- CloudFlow is a fictional business, and the datasets are synthetic/simulated.
- The analysis demonstrates an analytics workflow and does not represent actual company performance.
- The reported churn rate is a snapshot cancellation share, not a formal period-based churn calculation.
- The retention measure includes paused subscriptions.
- Historical successful-payment revenue is not the same as Monthly Recurring Revenue (MRR) or Annual Recurring Revenue (ARR).
- The current customer lifetime value measure is a simple historical revenue proxy, not a predictive CLV model.
- 2026 revenue covers January–October only.
- Satisfaction averages differ between Python and Power BI and require reconciliation.
- Observed relationships between product engagement and churn do not establish causation.
- Campaign event-sequence anomalies were identified during data validation.

## 18. Future Improvements

Potential improvements for future versions include:

- Develop formal cohort-based churn and retention analysis.
- Build predictive customer churn models using machine learning.
- Develop a more complete customer lifetime value model.
- Add customer cohort and retention-period analysis.
- Improve campaign attribution and ROI analysis.
- Add automated data refresh and reporting.
- Perform deeper customer support sentiment and issue analysis.
- Add customer-level drill-through and at-risk customer views.

## 19. Conclusion

The CloudFlow project demonstrates an end-to-end data analytics workflow, combining SQL database management, Python exploratory analysis, business KPI development and Power BI dashboard reporting.

By analyzing customer subscriptions, revenue, product usage, customer segmentation, marketing interactions and support performance, the project identifies meaningful patterns and translates them into business-focused recommendations.

The project demonstrates practical skills in data cleaning, data analysis, SQL querying, Python, DAX, data visualization, business understanding and analytical storytelling.

---

**Project:** Data Analytics – CloudFlow SaaS Customer Retention & Churn Analysis  
**Domain:** SaaS / Business Analytics  
**Tools:** SQL Server | Python | Power BI | DAX  
**Dataset:** Synthetic / Simulated
