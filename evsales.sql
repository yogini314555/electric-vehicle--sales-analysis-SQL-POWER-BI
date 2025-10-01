-- 1. EV Sales Overview Dashboard
-- a) Total EV Sales, Total Vehicle Sales, EV Penetration %
SELECT 
    SUM(electric_vehicles_sold) AS total_ev_sales,
    SUM(total_vehicles_sold) AS total_vehicle_sales,
    ROUND(SUM(electric_vehicles_sold) * 100.0 / NULLIF(SUM(total_vehicles_sold), 0), 2) AS ev_penetration_pct
FROM `ev-sales-by-state`;

-- b) EV Sales Trend (Monthly/Quarterly)
SELECT 
    d.fiscal_year,
    d.quarter,
    SUM(s.electric_vehicles_sold) AS total_ev_sales
FROM `ev-sales-by-state` s
JOIN dates d ON s.date = d.date
GROUP BY d.fiscal_year, d.quarter
ORDER BY d.fiscal_year, d.quarter;

-- c) EV Sales by Vehicle Category
SELECT 
    d.fiscal_year,
    d.quarter,
    s.vehicle_category,
    SUM(s.electric_vehicles_sold) AS ev_sales
FROM `ev-sales-by-state` s
JOIN dates d ON s.date = d.date
GROUP BY d.fiscal_year, d.quarter, s.vehicle_category
ORDER BY d.fiscal_year, d.quarter, s.vehicle_category;

-- 🔹 Measures
-- 1. Total EV Sales
SELECT SUM(electric_vehicles_sold) AS total_ev_sales
FROM `ev-sales-by-state`;
-- 2. Total Vehicle Sales
SELECT SUM(total_vehicles_sold) AS total_vehicle_sales
FROM `ev-sales-by-state`;
-- 3. EV Penetration %
SELECT 
  ROUND(SUM(electric_vehicles_sold) * 100.0 / NULLIF(SUM(total_vehicles_sold),0), 2) AS ev_penetration_pct
FROM `ev-sales-by-state`;
-- 4. YoY Growth %
WITH yearly_sales AS (
  SELECT d.fiscal_year, SUM(s.electric_vehicles_sold) AS ev_sales
  FROM `ev-sales-by-state` s
  JOIN dates d ON s.date = d.date
  GROUP BY d.fiscal_year
)
SELECT 
  curr.fiscal_year,
  ROUND((curr.ev_sales - prev.ev_sales) * 100.0 / NULLIF(prev.ev_sales,0), 2) AS yoy_growth_pct
FROM yearly_sales curr
LEFT JOIN yearly_sales prev ON curr.fiscal_year = prev.fiscal_year + 1;
-- 5. QoQ Growth %
WITH qtr_sales AS (
  SELECT d.fiscal_year, d.quarter, SUM(s.electric_vehicles_sold) AS ev_sales
  FROM `ev-sales-by-state` s
  JOIN dates d ON s.date = d.date
  GROUP BY d.fiscal_year, d.quarter
)
SELECT 
  curr.fiscal_year, curr.quarter,
  ROUND((curr.ev_sales - prev.ev_sales) * 100.0 / NULLIF(prev.ev_sales,0), 2) AS qoq_growth_pct
FROM qtr_sales curr
LEFT JOIN qtr_sales prev 
  ON curr.fiscal_year = prev.fiscal_year 
 AND curr.quarter = prev.quarter + 1;
-- 6. Cumulative EV Sales
SELECT d.date, SUM(s.electric_vehicles_sold) OVER (ORDER BY d.date) AS cumulative_ev_sales
FROM `ev-sales-by-state` s
JOIN dates d ON s.date = d.date;
-- ________________________________________
-- 🔹 Visuals
-- EV Sales Trend (Line Chart)
SELECT d.fiscal_year, d.quarter, SUM(s.electric_vehicles_sold) AS ev_sales
FROM `ev-sales-by-state` s
JOIN dates d ON s.date = d.date
GROUP BY d.fiscal_year, d.quarter
ORDER BY d.fiscal_year, d.quarter;
-- EV Sales by Category (Stacked Column)
SELECT d.fiscal_year, d.quarter, s.vehicle_category, SUM(s.electric_vehicles_sold) AS ev_sales
FROM `ev-sales-by-state` s
JOIN dates d ON s.date = d.date
GROUP BY d.fiscal_year, d.quarter, s.vehicle_category
ORDER BY d.fiscal_year, d.quarter;
-- EV vs Non-EV Share (Donut)
SELECT 
  SUM(electric_vehicles_sold) AS ev_sales,
  SUM(total_vehicles_sold) - SUM(electric_vehicles_sold) AS non_ev_sales
FROM `ev-sales-by-state`;

-- 2. State Performance Dashboard
-- State EV Sales
SELECT state, SUM(electric_vehicles_sold) AS state_ev_sales
FROM `ev-sales-by-state`
GROUP BY state
ORDER BY state_ev_sales DESC;
-- State EV Penetration %
SELECT state,
  SUM(electric_vehicles_sold) AS ev_sales,
  SUM(total_vehicles_sold) AS total_sales,
  ROUND(SUM(electric_vehicles_sold) * 100.0 / NULLIF(SUM(total_vehicles_sold),0),2) AS penetration_pct
FROM `ev-sales-by-state`
GROUP BY state;
-- EVs per PCS
SELECT s.state, 
  SUM(s.electric_vehicles_sold) AS ev_sales,
  c.`No. of Operational PCS`,
  ROUND(SUM(s.electric_vehicles_sold)*1.0/NULLIF(c.`No. of Operational PCS`,0),2) AS evs_per_pcs
FROM `ev-sales-by-state` s
JOIN `charging-units` c ON s.state = c.state
GROUP BY s.state, c.`No. of Operational PCS`;
-- Top 10 States by EV Sales
SELECT state, SUM(electric_vehicles_sold) AS ev_sales
FROM `ev-sales-by-state`
GROUP BY state
ORDER BY ev_sales DESC
LIMIT 10;
-- Bottom 10 States by Penetration
SELECT state, 
  ROUND(SUM(electric_vehicles_sold)*100.0/NULLIF(SUM(total_vehicles_sold),0),2) AS penetration_pct
FROM `ev-sales-by-state`
GROUP BY state
ORDER BY penetration_pct ASC
LIMIT 10;
-- ________________________________________

-- a) EV Sales & Penetration by State
SELECT 
    s.state,
    SUM(s.electric_vehicles_sold) AS state_ev_sales,
    SUM(s.total_vehicles_sold) AS state_total_sales,
    ROUND(SUM(s.electric_vehicles_sold) * 100.0 / NULLIF(SUM(s.total_vehicles_sold),0), 2) AS state_ev_penetration_pct
FROM `ev-sales-by-state` s
GROUP BY s.state
ORDER BY state_ev_sales DESC;
-- b) EVs per PCS (Infra Load)
SELECT 
    s.state,
    SUM(s.electric_vehicles_sold) AS state_ev_sales,
    c.`No. of Operational PCS`,
    ROUND(SUM(s.electric_vehicles_sold) * 1.0 / NULLIF(c.`No. of Operational PCS`,0), 2) AS evs_per_pcs
FROM `ev-sales-by-state` s
JOIN `charging-units` c ON s.state = c.state
GROUP BY s.state, c.`No. of Operational PCS`
ORDER BY evs_per_pcs DESC;
-- c) Top 10 States by EV Sales
SELECT 
    s.state,
    SUM(s.electric_vehicles_sold) AS state_ev_sales
FROM `ev-sales-by-state` s
GROUP BY s.state
ORDER BY state_ev_sales DESC
LIMIT 10;
-- ________________________________________
-- 3. Maker Insights Dashboard
-- Maker EV Sales
SELECT maker, SUM(electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers`
GROUP BY maker
ORDER BY maker_ev_sales DESC;
-- Maker Market Share %
SELECT maker,
  ROUND(SUM(electric_vehicles_sold)*100.0 / (SELECT SUM(electric_vehicles_sold) FROM `ev-sales-by-makers`),2) AS market_share_pct
FROM `ev-sales-by-makers`
GROUP BY maker
ORDER BY market_share_pct DESC;
-- Maker Sales by Category
SELECT maker, vehicle_category, SUM(electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers`
GROUP BY maker, vehicle_category
ORDER BY maker_ev_sales DESC;
-- Maker Sales Trend (Quarterly)
SELECT d.fiscal_year, d.quarter, m.maker, SUM(m.electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers` m
JOIN dates d ON m.date = d.date
GROUP BY d.fiscal_year, d.quarter, m.maker
ORDER BY d.fiscal_year, d.quarter, maker_ev_sales DESC;
-- Top 10 Makers
SELECT maker, SUM(electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers`
GROUP BY maker
ORDER BY maker_ev_sales DESC
LIMIT 10;
-- ________________________________________

--  EV Sales by Maker & Category
SELECT 
    m.maker,
    m.vehicle_category,
    SUM(m.electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers` m
GROUP BY m.maker, m.vehicle_category
ORDER BY maker_ev_sales DESC;
-- b) Market Share by Maker
SELECT 
    m.maker,
    ROUND(SUM(m.electric_vehicles_sold) * 100.0 / 
          (SELECT SUM(electric_vehicles_sold) FROM `ev-sales-by-makers`), 2) AS market_share_pct
FROM `ev-sales-by-makers` m
GROUP BY m.maker
ORDER BY market_share_pct DESC;
-- c) Maker Sales Trend (Quarterly)
SELECT 
    d.fiscal_year,
    d.quarter,
    m.maker,
    SUM(m.electric_vehicles_sold) AS maker_ev_sales
FROM `ev-sales-by-makers` m
JOIN dates d ON m.date = d.date
GROUP BY d.fiscal_year, d.quarter, m.maker
ORDER BY d.fiscal_year, d.quarter, maker_ev_sales DESC;
--  ________________________________________


