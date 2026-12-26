# E-Commerce Shipping & Delivery Performance Analysis

**Tools:** PostgreSQL 18 | SQL | Power BI | DAX

**Project Type:** Data Analytics | Business Intelligence | Exploratory Data Analysis

---

## 1. Project Overview

This project analyzes e-commerce shipping and delivery performance to identify shipment characteristics, warehouse blocks, product attributes, and customer-related factors associated with late deliveries.

Using PostgreSQL for data exploration, validation, transformation, and analytical querying, and Power BI for interactive visualization, the project investigates delivery performance patterns and translates the findings into actionable business recommendations.

The final deliverable is a three-page interactive Power BI dashboard designed to help business stakeholders understand delivery performance, identify operational segments requiring investigation, and support data-driven decision-making.

## 2. Business Problem

E-commerce businesses depend on reliable delivery operations to maintain customer satisfaction and operational efficiency.

However, late deliveries can create customer dissatisfaction, increase support interactions, and affect the overall delivery experience.

The business needs to understand which shipment characteristics and operational segments are associated with late deliveries.

### Business Question

**"Which shipment characteristics, warehouse blocks, and shipping methods are associated with late deliveries, and what operational improvements can help increase on-time delivery performance?"**

### Project Objectives

- Evaluate overall on-time and late delivery performance.
- Identify warehouse blocks with relatively higher late-delivery rates.
- Compare delivery performance across shipment modes.
- Analyze the relationship between product weight, importance, cost, and delivery outcomes.
- Investigate how discount levels are associated with late deliveries.
- Examine customer-related factors such as customer-care calls, prior purchases, ratings, and gender.
- Develop data-driven business recommendations based on the analytical findings.

## 3. Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL 18 | Data exploration, validation, transformation, and SQL analysis |
| SQL | Data aggregation, filtering, grouping, conditional logic, and analytical queries |
| Power BI Desktop | Interactive dashboard development and visualization |
| DAX | KPI calculations, calculated columns, and analytical measures |
| Power Query | Data connection, transformation, and preparation |
| GitHub | Project documentation and version control |

## 4. Dataset Description

The project uses an e-commerce shipping dataset containing 10,999 shipment records and 12 columns.

### Dataset Dimensions

- Total Records: 10,999
- Total Columns: 12
- Missing Values: 0
- Duplicate Records: 0
- Unique Shipment IDs: 10,999

### Dataset Columns

| Column | Description |
|---|---|
| ID | Unique shipment identifier |
| Warehouse_block | Warehouse block associated with the shipment |
| Mode_of_Shipment | Shipment transportation method |
| Customer_care_calls | Number of customer-care calls associated with the shipment |
| Customer_rating | Customer rating |
| Cost_of_the_Product | Product cost |
| Prior_purchases | Number of previous purchases |
| Product_importance | Product importance classification |
| Gender | Customer gender |
| Discount_offered | Discount offered on the product |
| Weight_in_gms | Product weight in grams |
| Reached.on.Time_Y.N | Delivery outcome indicator |

### Target Variable

The target variable is `Reached.on.Time_Y.N`.

- `0` = Reached on time
- `1` = Did not reach on time (Late)

For analysis, the target variable was transformed into a more readable delivery-status classification.

## 5. Data Preparation & SQL Workflow

PostgreSQL was used to prepare and analyze the dataset.

### Step 1: Data Exploration

Initial exploration included:

- Checking the total number of records.
- Identifying duplicate records.
- Validating unique shipment IDs.
- Checking missing values.
- Understanding column types and distributions.
- Examining categorical values and numerical ranges.

### Step 2: Data Validation and Cleaning

The dataset was validated and checked for missing values, duplicate records, and inconsistent categorical formatting.

No missing values or duplicate records were identified.

A cleaned SQL view named `deliveries_cleaned` was created while retaining the original table.

The transformation included:

- Trimming unwanted whitespace.
- Standardizing warehouse block values using uppercase formatting.
- Standardizing shipment mode and product importance values using proper case.
- Standardizing gender values using uppercase formatting.

Example SQL:

```sql
CREATE OR REPLACE VIEW deliveries_cleaned AS
SELECT
    id,
    UPPER(TRIM(warehouse_block)) AS warehouse_block,
    INITCAP(TRIM(mode_of_shipment)) AS mode_of_shipment,
    customer_care_calls,
    customer_rating,
    cost_of_the_product,
    prior_purchases,
    INITCAP(TRIM(product_importance)) AS product_importance,
    UPPER(TRIM(gender)) AS gender,
    discount_offered,
    weight_in_gms,
    reached_on_time_y_n
FROM deliveries;
```

### Step 3: Analytical SQL Queries

SQL was used to investigate:

- Overall delivery performance.
- Late-delivery rates by warehouse.
- Shipment mode comparisons.
- Product weight and importance analysis.
- Product cost segmentation.
- Discount-related delivery patterns.
- Customer-care call analysis.
- Prior-purchase behaviour.
- Customer rating comparisons.
- Gender-based shipment distribution.
- Contribution of different shipment segments to total late deliveries.

Analytical techniques included:

- Aggregate functions (`COUNT`, `SUM`, `AVG`)
- Conditional logic (`CASE WHEN`)
- Grouping and filtering (`GROUP BY`, `WHERE`, `HAVING`)
- Common Table Expressions (CTEs)
- Subqueries
- Percentage calculations
- Conditional aggregation

## 6. Power BI Dashboard

An interactive three-page Power BI dashboard was developed to present the analytical results.

The report includes KPI cards, charts, slicers, and DAX measures to make delivery performance easier to explore.

### Page 1: Delivery Performance Overview

**Objective:** Understand the overall delivery performance and compare warehouse blocks and shipment modes.

Key metrics:

- Total Shipments
- Late Shipments
- On-Time Shipments
- On-Time Delivery Rate

Visualizations:

- Delivery Status Distribution
- Late Delivery Rate by Warehouse
- Late Delivery Rate by Shipment Mode

Dashboard Screenshot:

![Delivery Performance Overview](Screenshots/Delivery_Performance_Overview.png)

### Page 2: Shipment & Product Analysis

**Objective:** Investigate how shipment and product characteristics are associated with late deliveries.

Visualizations:

- Late Delivery Rate by Weight Category
- Late Delivery Rate by Product Importance
- Late Delivery Rate by Product Cost
- Late Delivery Rate by Discount Segment
- Contribution to Late Shipments by Weight Category

Additional analysis focuses on the relationship between product weight and discount levels.

Dashboard Screenshot:

![Shipment and Product Analysis](Screenshots/Shipment&Product_Analysis.png)

### Page 3: Customer & Operational Insights

**Objective:** Examine customer-related characteristics and their relationship with delivery outcomes.

Visualizations:

- Late Delivery Rate by Customer Care Calls
- Late Delivery Rate by Prior Purchases
- Average Customer Rating by Delivery Status
- Shipment Distribution by Gender

Dashboard Screenshot:

![Customer and Operational Insights](Screenshots/Customer&Operational_Insights.png)

## 7. Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Shipments | 10,999 |
| On-Time Shipments | 4,436 |
| Late Shipments | 6,563 |
| On-Time Delivery Rate | 40.33% |
| Late Delivery Rate | 59.67% |
| Average Customer Rating | 2.99 / 5 |
| Average Customer Care Calls | 4.05 |
| Average Product Cost | 210.20 |
| Average Discount Offered | 13.37 |
| Average Product Weight | 3,634.02 g |

## 8. Key Business Insights

### 8.1 Overall Delivery Performance

- Out of 10,999 shipments, 6,563 were delivered late.
- The overall late-delivery rate was 59.67%.
- Only 40.33% of shipments reached customers on time.

**Insight:** The dataset indicates a substantial gap in on-time delivery performance, making delivery reliability an important area for operational investigation.

### 8.2 Warehouse Performance

| Warehouse | Late Shipments | Late Delivery Rate |
|---|---:|---:|
| B | 1,104 | 60.23% |
| F | 2,194 | 59.85% |
| D | 1,096 | 59.76% |
| C | 1,094 | 59.68% |
| A | 1,075 | 58.65% |

**Insight:**

- Warehouse B recorded the highest late-delivery rate at 60.23%.
- Warehouse F contributed the highest number of late shipments at 2,194.
- The difference in late-delivery rates across warehouses was relatively small.

This indicates that warehouse-specific performance differences exist, but the overall problem appears across all warehouse blocks.

### 8.3 Shipment Mode Analysis

| Shipment Mode | Late Shipments | Late Delivery Rate |
|---|---:|---:|
| Flight | 1,069 | 60.16% |
| Ship | 4,459 | 59.76% |
| Road | 1,035 | 58.81% |

**Insight:**

- Flight had the highest late-delivery rate at 60.16%.
- Ship contributed the highest number of late shipments because of its larger shipment volume.
- The difference between the highest and lowest late-delivery rates was only 1.35 percentage points.

Shipment mode alone does not explain much variation in delivery performance.

### 8.4 Product Weight Analysis

Weight categories were created for analytical segmentation:

- Light: Below 2,000 grams
- Medium: 2,000–3,999 grams
- Heavy: 4,000 grams and above

| Weight Category | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| Light | 3,241 | 2,197 | 67.79% |
| Medium | 1,790 | 1,788 | 99.89% |
| Heavy | 5,968 | 2,578 | 43.20% |

**Insight:**

- Medium-weight shipments recorded an exceptionally high late-delivery rate of 99.89%.
- Light shipments had a late-delivery rate of 67.79%.
- Heavy shipments had the lowest late-delivery rate at 43.20%.

Medium-weight shipments require further investigation because their delivery performance differs significantly from the other categories.

### 8.5 Product Importance Analysis

| Product Importance | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| High | 948 | 616 | 64.98% |
| Medium | 4,754 | 2,807 | 59.05% |
| Low | 5,297 | 3,140 | 59.28% |

**Insight:**

High-importance products recorded the highest late-delivery rate at 64.98%.

However, the difference between product importance categories is relatively modest compared with the weight and discount patterns.

### 8.6 Product Cost Analysis

Product cost categories:

- Low Cost: Below 150
- Medium Cost: 150–249.99
- High Cost: 250 and above

| Cost Category | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| Low Cost | 1,427 | 933 | 65.38% |
| Medium Cost | 6,707 | 4,043 | 60.28% |
| High Cost | 2,865 | 1,587 | 55.39% |

**Insight:**

- Low-cost products had the highest late-delivery rate at 65.38%.
- High-cost products had the lowest rate at 55.39%.
- Medium-cost products contributed the largest share of late shipments because they represented the largest shipment segment.

### 8.7 Discount Analysis

Discount segmentation:

- Low Discount: 1–10
- Medium Discount: 11–20
- High Discount: Above 20

| Discount Segment | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| Low Discount | 7,492 | 3,515 | 46.92% |
| Medium Discount | 1,298 | 1,298 | 100.00% |
| High Discount | 2,209 | 2,209 | 100.00% |

**Insight:**

A particularly unusual pattern was identified:

- All shipments with discounts from 11 to 65 were late.
- There were 2,647 shipments with discounts of 11 or above.
- These shipments represented approximately 40.33% of all late shipments.
- The 100% late-delivery pattern persisted across all three shipment modes.

This finding requires validation before it can be treated as an operational relationship. It may reflect a data-generation rule or another underlying data issue.

### 8.8 Contribution to Late Shipments by Weight

| Weight Category | Late Shipments | Contribution to Total Late Shipments |
|---|---:|---:|
| Heavy | 2,578 | 39.28% |
| Light | 2,197 | 33.48% |
| Medium | 1,788 | 27.24% |

**Insight:**

Heavy shipments contributed the largest share of total late shipments, even though their late-delivery rate was the lowest.

This highlights the importance of distinguishing between delivery rate and shipment-volume contribution.

A segment can have a lower late-delivery rate but still contribute a large number of late shipments because of its higher volume.

### 8.9 Customer Care Calls Analysis

| Customer Care Calls | Total Shipments | Late Shipments | Late Delivery Rate |
|---:|---:|---:|---:|
| 2 | 638 | 416 | 65.20% |
| 3 | 3,217 | 2,011 | 62.51% |
| 4 | 3,557 | 2,126 | 59.77% |
| 5 | 2,328 | 1,360 | 58.42% |
| 6 | 1,013 | 523 | 51.63% |
| 7 | 246 | 127 | 51.63% |

**Insight:**

The late-delivery rate generally decreased as the number of customer-care calls increased.

However, the dataset does not establish whether the calls occurred before or after the delivery delay. Therefore, this pattern should not be interpreted as evidence that additional calls improve delivery performance.

### 8.10 Prior Purchases Analysis

| Purchase Category | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| Low (1–2) | 2,599 | 1,625 | 62.52% |
| Medium (3–5) | 7,397 | 4,347 | 58.77% |
| High (6+) | 1,003 | 591 | 58.92% |

**Insight:**

Customers with fewer prior purchases had the highest late-delivery rate at 62.52%.

The difference between medium- and high-purchase groups was negligible.

### 8.11 Customer Rating Analysis

| Delivery Status | Average Customer Rating |
|---|---:|
| On Time | 2.97 |
| Late | 3.01 |

**Insight:**

The average customer ratings were nearly identical across delivery statuses.

This suggests that delivery status alone does not explain much variation in customer ratings in this dataset.

### 8.12 Gender Distribution

| Gender | Total Shipments | Late Shipments | Late Delivery Rate |
|---|---:|---:|---:|
| Female | 5,545 | 3,296 | 59.44% |
| Male | 5,454 | 3,267 | 59.90% |

**Insight:**

Shipment distribution was nearly balanced between male and female customers.

The late-delivery rates were also very similar, indicating no meaningful difference for operational decision-making.

## 9. Business Recommendations

Based on the analysis, the following recommendations could help guide further operational investigation.

### Recommendation 1: Investigate Medium-Weight Shipments

**Finding:** Medium-weight shipments had a 99.89% late-delivery rate.

**Recommended actions:**
- Audit the handling and processing workflow for medium-weight shipments.
- Check whether specific warehouse blocks disproportionately handle this category.
- Investigate possible classification, packaging, or shipment-processing issues.
- Compare this segment against the original shipment records to validate the unusual pattern.

**Expected business benefit:** Identify potential operational bottlenecks and improve delivery reliability for this segment.

### Recommendation 2: Validate High-Discount Shipment Patterns

**Finding:** Every shipment with a discount of 11 or above was late.

**Recommended actions:**
- Validate the relationship between discount values and the target variable.
- Check whether the dataset contains a rule linking discount levels to late-delivery labels.
- Investigate whether high-discount shipments follow different fulfilment or dispatch processes.
- Avoid changing discount policies until the relationship has been validated.

**Expected business benefit:** Determine whether discount-related shipment patterns reflect a genuine operational issue or a data-generation artefact.

### Recommendation 3: Focus on High-Volume Late Shipment Segments

**Finding:** Heavy shipments contributed 39.28% of all late shipments.

**Recommended actions:**
- Examine heavy-shipment handling processes.
- Review whether packaging and warehouse workflows can be optimized.
- Compare heavy-shipment performance across warehouse blocks and shipment modes.
- Prioritize process improvements based on both shipment volume and late-delivery rate.

**Expected business benefit:** Potentially reduce a substantial portion of late-shipment volume.

### Recommendation 4: Investigate Warehouse-Level Performance

**Finding:** Warehouse B had the highest late-delivery rate, while Warehouse F had the highest number of late shipments.

**Recommended actions:**
- Conduct a comparative operational review of warehouse blocks.
- Investigate differences in processing and dispatch procedures.
- Examine whether shipment composition explains some of the observed differences.
- Monitor late-delivery rates regularly at the warehouse level.

**Expected business benefit:** Identify warehouse-specific performance gaps and opportunities for process standardization.

### Recommendation 5: Review Customer-Care Interaction Patterns

**Finding:** Shipments associated with two or three customer-care calls had higher late-delivery rates.

**Recommended actions:**
- Investigate the reasons behind customer-care calls.
- Examine whether calls relate to dispatch delays, tracking issues, or delivery complaints.
- Capture the timing and resolution status of customer interactions in future datasets.
- Use recurring support issues to identify potential delivery-process problems.

**Expected business benefit:** Improve issue identification and customer support processes.

### Recommendation 6: Establish Delivery Performance Monitoring

**Finding:** Overall late-delivery performance was 59.67%.

**Recommended actions:**
- Establish regular monitoring of on-time and late-delivery rates.
- Track warehouse-level and shipment-mode performance.
- Monitor high-risk shipment segments.
- Introduce operational targets based on validated business benchmarks.
- Review performance trends when timestamp data becomes available.

**Expected business benefit:** Improve visibility into delivery operations and support continuous performance improvement.

## 10. Key Analytical Takeaways

The analysis highlights several important distinctions:

1. A high late-delivery rate does not necessarily mean the segment contributes the most late shipments.
2. Shipment volume should be considered alongside delivery rates when prioritizing operational improvements.
3. Warehouse and shipment-mode differences are relatively small compared with some product-related patterns.
4. The discount and medium-weight findings require additional validation before causal conclusions can be drawn.
5. Customer-related attributes should be interpreted carefully, particularly when the dataset lacks information about the timing and reasons behind customer interactions.

## 11. Project Limitations

The dataset provides useful shipment-level information but has several limitations.

- No actual delivery dates or timestamps are available.
- No promised delivery dates are available.
- No actual delivery routes or geographical information are available.
- No city-tier information is available.
- No delivery distance or transportation cost information is available.
- No warehouse processing timestamps are available.
- No delivery executive or delivery-attempt information is available.
- No explanation of customer-care call timing or reasons is available.

Additionally, the strong relationship between discount levels and late-delivery labels, as well as the unusually high late-delivery rate for medium-weight shipments, requires further validation.

Consequently, this project identifies associations and potential areas for investigation rather than proving the causes of delivery delays.

## 12. Future Improvements

With access to richer operational data, the analysis could be extended through:

- Delivery time and delay-duration analysis.
- Route-level delivery performance monitoring.
- City and regional delivery comparisons.
- Warehouse processing efficiency analysis.
- Delivery cost and cost-to-serve analysis.
- Predictive modelling for late-delivery risk.
- Identification of the operational factors that most strongly contribute to delays.

## 13. Repository Structure

```text
ecommerce-shipping-delivery-analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_data_cleaning.sql
│   ├── 03_late_delivery_analysis1.sql
│   └── 04_late_delivery_analysis2.sql
│
├── PowerBI/
│   └── Ecommerce_Delivery_Dashboard.pbix
│
├── Screenshots/
│   ├── 01_Delivery_Performance_Overview.png
│   ├── 02_Shipment&Product_Analysis.png
│   └── 03_Customer&Operational_Insights.png
```

## 14. How to Use This Project

1. Clone or download this repository.
2. Obtain the original dataset from the source documented below.
3. Create a PostgreSQL database.
4. Import the dataset into PostgreSQL using the documented table structure.
5. Execute the SQL scripts in the specified order.
6. Open the Power BI `.pbix` file using Power BI Desktop.
7. Configure the PostgreSQL connection if required.
8. Explore the three dashboard pages and use the available slicers.

**Database:** PostgreSQL 18

**Dashboard:** Power BI Desktop

---

## 15. Author

**Simran Burnwal**

Aspiring Data Analyst | SQL | PostgreSQL | Power BI | Excel | Python

This project demonstrates my ability to work through a data analytics workflow, from data validation and SQL-based analysis to interactive dashboard development and business-oriented interpretation.

**Thank you for exploring this project!**
