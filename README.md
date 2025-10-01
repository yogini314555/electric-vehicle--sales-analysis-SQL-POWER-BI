# electric-vehicle--sales-analysis-SQL-POWER-BI
⚡ Electric Vehicle (EV) Sales Analysis
📌 Project Overview

This project analyzes electric vehicle (EV) sales data using SQL and Power BI.
The goal is to understand sales trends, regional performance, manufacturer contributions, and market penetration to help stakeholders make data-driven decisions for strategic planning in the EV industry.

🎯 Objectives

Identify top-selling EV manufacturers and models.

Analyze EV sales trends over time (monthly, quarterly, yearly).

Evaluate state-level EV penetration and growth.

Study product-wise and category-wise sales distribution.

Provide actionable recommendations for improving market strategy.

📂 Dataset

The project uses multiple datasets:

dim_date → Date dimension table (date, month, year, quarter).

electric_vehicle_sales_by_makers → Sales data by manufacturer:

maker_name, vehicle_name, sales_count, month_id, etc.

electric_vehicle_sales_by_state → Sales data by state:

state, total_sales, total_PCS, ev_penetration_percent, etc.

Download the dataset:

From this repository: 📄 https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/Charging-Units.csv
https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/Dates.csv
https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/EV-Sales-By-Makers.csv
https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/EV-Sales-By-State.csv

🔍 Analysis Performed
Using SQL

Data cleaning and preprocessing (handling duplicates, nulls).

Queries to calculate:

Total EV sales by state and manufacturer.

Monthly and yearly sales trends.

EV penetration % by state.

Gap analysis: High PCS, Low EV sales states.

Top 5 manufacturers and vehicles by sales.

Using Power BI

Visualizations created:

Bar Charts → Top manufacturers and states by sales.

Line Charts → Monthly/Quarterly sales trends.

Scatter Plot → EV penetration vs. PCS (gap analysis).

Map Visuals → State-wise EV penetration.

Cards & KPIs → Total sales, average penetration %, etc.

📊 Tools & Technologies

SQL (MySQL / PostgreSQL / SQLite) → Data querying & aggregation

Power BI Desktop → Interactive dashboards, visualizations, and KPIs

Excel (optional) → Data exploration and validation

📈 Key Insights

Top EV-selling manufacturers dominate nearly 60–70% of total sales.

2-wheelers account for highest sales due to affordability and demand.

EV penetration is highest in urbanized states with better infrastructure.

Gap analysis identified states with high PCS but low EV penetration, highlighting market opportunities.

Monthly sales trends show seasonal spikes during festival or policy-driven incentives.

💡 Recommendations

Focus marketing and infrastructure investment in states with high PCS but low EV penetration.

Promote top-selling EV models with incentives or bundles.

Improve charging infrastructure in under-penetrated regions.

Track and optimize manufacturer performance to balance market share.

Use seasonal sales trends to plan inventory and promotional campaigns.

🚀 How to Run

Clone the repository:

git clone https://github.com/your-username/ev-sales-analysis.git


Load datasets into your SQL database.

Open and run queries in https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/evsales.sql.

Open https://github.com/yogini314555/electric-vehicle--sales-analysis-SQL-POWER-BI/blob/main/electric%20vehicle%20power%20bi.pbix to explore interactive visuals.

📌 Project Structure
ev-sales-analysis/
│── data/                
│   └── EV_Sales_Dataset.zip        # Raw datasets  
│
│── sql/                 
│   └── queries.sql                 # SQL queries for analysis  
│
│── PowerBI/           
│   └── EV_Sales_Dashboard.pbix     # Power BI dashboard file  
│
│── images/              
│   └── charts/                     # Exported screenshots of visuals  
│
│── README.md                        # Project documentation  

📸 Dashboard Preview

<img width="1410" height="802" alt="Screenshot 2025-10-02 005014" src="https://github.com/user-attachments/assets/c5e5b313-972e-4259-87e8-a6cffc672646" />
<img width="1418" height="789" alt="Screenshot 2025-10-02 005039" src="https://github.com/user-attachments/assets/58dcea77-fbf6-484d-a30e-ca6bc40acf3f" />
<img width="1439" height="794" alt="Screenshot 2025-10-02 005100" src="https://github.com/user-attachments/assets/06868604-358c-4ff5-bf4f-405f5bb69f44" />
<img width="1441" height="800" alt="Screenshot 2025-10-02 005121" src="https://github.com/user-attachments/assets/d3896b57-56fa-431a-a13e-feb08a207443" />






🙌 Acknowledgements

Datasets: Internal EV sales data / public EV datasets

Tools: SQL & Power BI Desktop

Inspired by real-world EV market analysis & industry trends
