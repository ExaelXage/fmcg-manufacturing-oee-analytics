{\rtf1\ansi\ansicpg1254\cocoartf2639
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx566\tx1133\tx1700\tx2267\tx2834\tx3401\tx3968\tx4535\tx5102\tx5669\tx6236\tx6803\pardirnatural\partightenfactor0

\f0\fs24 \cf0 -- FMCG MANUFACTURING OEE & DOWNTIME ANALYTICS - BIGQUERY SQL SCRIPTS\
-- Author: F. Gokay Yurt | Food Engineer & Data Analyst\
-- ==============================================================================\
\
-- QUERY 1: YIELD & EFFICIENCY BY SHIFT (The Lazy Shift Analysis)\
-- Objective: Identify which production line and shift are failing to meet target output.\
SELECT \
    Shift,\
    Production_Line,\
    SUM(Target_Production_kg) AS Total_Target_kg,\
    SUM(Actual_Production_kg) AS Total_Actual_kg,\
    ROUND((SUM(Actual_Production_kg) / SUM(Target_Production_kg)) * 100, 2) AS Yield_Percentage\
FROM \
    `fmcg_production.oee_logs`\
GROUP BY \
    Shift, Production_Line\
ORDER BY \
    Yield_Percentage ASC;\
\
-- QUERY 2: DOWNTIME BOTTLENECKS (The Machine Breakdown Analysis)\
-- Objective: Calculate total minutes lost per production line and pinpoint the primary downtime reasons.\
SELECT \
    Production_Line,\
    Downtime_Reason,\
    COUNT(Production_ID) AS Incident_Count,\
    SUM(Downtime_Minutes) AS Total_Downtime_Minutes\
FROM \
    `fmcg_production.oee_logs`\
WHERE \
    Downtime_Reason != 'None'\
GROUP BY \
    Production_Line, Downtime_Reason\
ORDER BY \
    Total_Downtime_Minutes DESC;\
\
-- QUERY 3: WASTE & QA REJECTS (The Quality Katastrophe)\
-- Objective: Identify which products are generating the most waste and their specific quality rejection reasons.\
SELECT \
    Product_SKU,\
    QA_Reject_Reason,\
    ROUND(SUM(Waste_kg), 2) AS Total_Waste_kg\
FROM \
    `fmcg_production.oee_logs`\
WHERE \
    QA_Reject_Reason != 'None'\
GROUP BY \
    Product_SKU, QA_Reject_Reason\
ORDER BY \
    Total_Waste_kg DESC;}