# 🏭 FMCG Manufacturing: OEE & Downtime Analytics

## 📌 Project Overview
The objective of this project is to analyze 6 months of manufacturing data (5000+ production logs) to identify operational bottlenecks, calculate Overall Equipment Effectiveness (OEE) indicators, and reduce material waste in a simulated FMCG food production plant.

## 🛠️ Tools & Technologies Used
* **Python (Pandas, NumPy):** Engineered a synthetic, highly realistic industrial dataset mimicking SAP PP/QM logs.
* **SQL (Google BigQuery):** Aggregated machine downtime, calculated shift yield percentages, and categorized QA rejects.
* **Google Looker Studio:** Designed a dynamic, dark-themed executive dashboard for Plant Managers to monitor KPIs in real-time.

## 📊 Key Operational Insights
1. **Shift Efficiency (Yield):** Identified significant yield drops during specific shifts, highlighting potential operator fatigue or lack of supervision.
2. **Downtime Bottlenecks:** Discovered that *Machine Breakdowns* and *Material Shortages* account for the highest lost production minutes, indicating a need for better preventative maintenance and SAP MM inventory alignment.
3. **Quality & Waste (QA Rejects):** Pinpointed specific SKUs suffering from severe *Weight Variance* and *Packaging Defects*, directly translating to thousands of kilograms in material waste.

## 📁 Repository Contents
* `FMCG_Manufacturing_OEE_Data.csv`: The core dataset containing 5000 production records across 3 lines.
* `oee_analysis_queries.sql`: BigQuery SQL scripts for extracting actionable manufacturing insights.
* `Manufacturing_OEE_Downtime_Analytics.pdf`: The final executive dashboard.

---
*Prepared by F.Gökay Yurt | Food Engineer & Data Analyst*
