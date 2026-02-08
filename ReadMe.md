# BMW Business Insights Dashboard

## Overview

![bmw dashboard](/Power%20BI%20Files/bmw_dashboard.jpg)

This project presents a comprehensive **BMW Business Insights Dashboard** built using cleaned and validated vehicle listing data.  
The dashboard is supported by structured SQL analysis and focuses on **pricing trends, mileage behavior, transmission performance, and model dominance** across years.

The goal is to enable **data-driven insights for automotive analytics**, inventory evaluation, and business intelligence use cases.

---

## Dataset
- **Source:** BMW vehicle listings dataset
- **Total Records:** 10,781
- **Granularity:** Model-year level
- **Key Attributes:**
  - Model
  - Year
  - Price
  - Transmission
  - Fuel Type
  - Mileage
  - MPG
  - Tax & Tax Percentage
  - Engine Size

---

## Data Preparation
Key data cleaning steps:
- Trimmed categorical fields (`model`, `transmission`, `fuelType`)
- Calculated **Tax Percentage** relative to vehicle price
- Validated null values (no missing records found)
- Created a cleaned temporary table for analysis

---

## Dashboard Highlights

### KPI Metrics
- BMW Series in Focus
- Fuel Type
- Transmission Type
- Median Vehicle Price
- Median Fuel Efficiency (MPG)

### Visual Insights
1. **Average Vehicle Price by Model Year**
   - Shows long-term pricing evolution across years

2. **Key Metrics by Transmission Type**
   - Median price, mileage, and fuel efficiency comparison

3. **Mileage Distribution by BMW Series**
   - Contribution of each series to total mileage
   - Includes average mileage indicator

4. **Total Vehicle Price by BMW Series**
   - Aggregated price contribution by model line

---

## Business Questions Answered

### 1. Top BMW Model by Average Price Each Year
- Z3 led briefly in the late 1990s
- 3 Series dominated early 2000s
- 1 Series led during mid-to-late 2000s

### 2. Models with Highest Total Mileage (by Fuel Type)
- 3 Series (Diesel) ranked highest
- Diesel variants dominate top mileage contributors

### 3. Highest Tax Percentage Models
- 3 Series (1999): 20.42%
- 5 Series (2002): 20.38%

### 4. Highest MPG Model
- BMW i3 (2014–2017) achieved peak MPG of 470.8

### 5. Most Frequently Appearing Model
- BMW 3 Series with 2,443 records

---

## Tools & Technologies
- **SQL (PostgreSQL)**
- **Data Visualization Tool** (Power BI / equivalent)
- **Dashboard Design** with business-focused KPIs

---

## Key Takeaways
- 3 Series consistently leads across pricing, mileage, and frequency
- Diesel engines show strong mileage dominance
- Automatic transmissions balance price and efficiency
- Pricing trends rise sharply post-2015

---