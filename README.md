# 📊 Sales & Profitability Dashboard (Power BI + SQL)

## 📌 Project Overview
This project was initiated from an executive request to build a **one-page dashboard** that provides a clear overview of:
- Sales performance
- Profitability
- Monthly trends
- Performance across product category, region, and customer segment

The goal is to support **data-driven decision making** and evaluate whether **revenue growth translates into real profitability**.

---

## ❗ Business Questions

**BQ1**  
Although overall sales are growing, it is unclear whether the growth is driven by **profitable segments**, creating risk in strategic decisions.

**BQ2**  
There is no clear visibility into **sales and profit trends over time**, making planning and resource allocation difficult.

---

## 🧠 Hypotheses

- **H1:** Sales growth is driven primarily by **low-margin products**
- **H2:** Sales and profit vary over time → requires **monthly/quarterly analysis**
- **H3:** Increased use of **discounts** may be reducing profit margin

---

## 🌳 KPI Framework

A KPI Tree was designed to break down business performance into key metrics:
- Total Revenue
- Total Profit
- Gross Profit Margin (GPM)
- Average Order Value (AOV)
- Average Discount

---

## 🗂️ Data Description

**Grain:** Order-level data  

**Key Fields:**
- Order & Customer: `order_id`, `customer_id`, `customer_segment`
- Product: `product_category`, `product_id`
- Sales: `quantity`, `base_price`, `discount_rate`, `sales_amount`
- Cost & Profit: `COGS`, `profit`
- Others: `order_date`, `region`, `ship_mode`

---

## ⚙️ Data Preparation

- Transformed raw data into an **Analytical Base Table (ABT)** using SQL  
- Cleaned and standardized data in Power Query:
  - Fixed inconsistent formats (e.g., month, ship_mode)
  - Removed duplicates and handled missing values
  - Ensured correct data types for analysis

---

## 📈 Dashboard & Analysis

Built an interactive dashboard in Power BI covering:
- **Business Overview:** Sales, Profit, GPM
- **Trend Analysis:** Monthly and quarterly performance
- **Segment Analysis:** Product category, region, customer segment

The analysis follows a structured flow:
> Overview → Comparison → Anomalies → Insights → Recommendations

---

## 🔍 Key Insights

- **Product mix is the primary driver of profitability**
- High sales in **Furniture (low margin)** reduce overall GPM
- **Technology & Office Supplies** contribute higher margins
- **Customer mix impacts margin** (Corporate > Consumer)
- Discounts and shipping are **not the main cause** of margin decline

---

## 🚀 Recommendations

### 1. Product Strategy
- Reduce reliance on low-margin categories (e.g., Furniture)
- Optimize pricing, cost, and discount at SKU level
- Introduce product bundling to improve margin

### 2. Discount Strategy
- Set minimum GPM threshold for discounting
- Allocate discounts to high-margin products

### 3. Customer Strategy
- Focus on **Corporate segment** for high-margin categories
- Align promotions and sales targets accordingly

### 4. Logistics Strategy
- Introduce minimum order value or shipping conditions
- Encourage cost-efficient shipping methods

---

## 🛠️ Tools Used

- SQL (Data Transformation)
- Power BI (Dashboard & Visualization)
- Power Query (Data Cleaning)

---

## 📌 Conclusion

This project highlights that **revenue growth alone is not sufficient**.  
Understanding **profitability drivers such as product mix and customer mix** is essential for sustainable business performance.
