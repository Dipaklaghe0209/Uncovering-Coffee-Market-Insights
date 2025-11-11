# Uncovering-Coffee-Market-Insights
# ☕ Coffee Sales Analytics & Market Potential Report  
### *An End-to-End SQL Data Analysis Project by Dipak Laghe*

---

## 📌 Project Overview
This project focuses on analyzing coffee sales data across multiple cities to uncover revenue trends, customer behavior, and market potential — using **pure SQL**.  
The analysis identifies key metrics like total coffee revenue, city-wise sales performance, top products, and monthly growth trends.

---

## 🎯 Objective
To perform a complete business analysis using SQL queries and derive actionable insights, such as:
- Which cities generate the most coffee revenue?
- Who are the top-performing products and customers?
- How does average sales compare to city rent?
- Which cities hold the highest market potential for future growth?

---

## 🧩 Datasets Used
The analysis is based on four relational datasets:

| Table Name | Description | Row Count |
|-------------|--------------|------------|
| **city** | Contains city-level demographics including population, rent, and rank | 497 |
| **customers** | Details of customers and their associated cities | 28 |
| **products** | Coffee and beverage product details | 28 |
| **sales** | Sales transaction data (date, amount, customer, and product) | 10,388 |

---

## 🧠 SQL Techniques Used
This project was built entirely using **MySQL**, showcasing core data analysis techniques:

- 🧩 **Joins** (INNER, LEFT)  
- 📊 **Aggregations** (SUM, COUNT, AVG)  
- 🧮 **GROUP BY** and **ORDER BY**  
- 🧱 **CTEs (WITH clauses)**  
- 🪜 **Window Functions** (`DENSE_RANK()`, `LAG()`)  
- 📅 **Date Functions** (`YEAR()`, `QUARTER()`, `EXTRACT()`)  
- 🔢 **Data Transformation** (`ROUND()`, `CAST()`)

---

## 💻 Key SQL Queries (Q1–Q10)
Each query answers a specific business question:

| # | Business Question | Description |
|---|--------------------|-------------|
| **Q1** | Coffee Consumers Count | Estimates coffee drinkers per city (25% of population) |
| **Q2** | Total Revenue (Q4 2023) | Calculates overall and city-wise coffee revenue |
| **Q3** | Product Orders | Counts total units sold for each product |
| **Q4** | Average Sale per Customer | Computes average sales per customer in each city |
| **Q5** | Population vs Coffee Consumers | Compares potential vs active coffee customers |
| **Q6** | Top 3 Products by City | Ranks products by total orders per city |
| **Q7** | Coffee Customers by City | Finds unique customers who purchased coffee |
| **Q8** | Average Sale vs Rent | Analyzes profitability based on rent and sales |
| **Q9** | Monthly Sales Growth | Measures month-over-month growth rate per city |
| **Q10** | Market Potential | Identifies top 3 cities with highest business potential |

---

## 📊 Visual Insights (from SQL Results)
The SQL outputs were visualized using **Gamma App** to create a professional report.

**Key Visuals:**
- 📈 *City-wise Coffee Revenue (Q4 2023)* – Pune, Delhi, Jaipur lead the market  
- 🥇 *Top 3 Products by City* – Espresso & Latte dominate sales  
- 💰 *Average Sale vs Rent* – Shows profitability and cost efficiency per city  
- 📆 *Monthly Growth Trends* – Reveals seasonal demand patterns  

---

## 🏙 Top 3 Cities by Market Potential
1. **Pune** — Highest total revenue & strong avg sale per customer  
2. **Delhi** — Largest estimated coffee consumer base (7.7M)  
3. **Jaipur** — Low rent per customer, strong profitability potential  

---

## 🧩 Project Learnings
✅ Mastered complex SQL techniques like CTEs & window functions  
✅ Built end-to-end data analytics workflow using SQL only  
✅ Learned to derive actionable insights from raw relational data  
✅ Enhanced storytelling and presentation using Gamma App  

---

## 🛠️ Tools & Environment
- **Database:** MySQL  
- **Query Execution:** MySQL Workbench / DBeaver  
- **Presentation:** Gamma App (for visualization & storytelling)  
- **Language:** SQL  

---

## 📁 Repository Structure
📂 Coffee_Sales_Analytics_Project/
│
├── 📄 Uncovering_Coffee_Market_Insights.sql # Main SQL file (all queries Q1–Q10)
├── 📊 Coffee_Analytics_Results.zip # CSV results of SQL outputs
├── 📘 Coffee_Sales_Analytics_Report.pdf # Final presentation report
└── 🧾 README.md # Project documentation



---

## 🏁 Conclusion
This project demonstrates how SQL alone can be leveraged to perform advanced business analysis — from raw data to insights and decision-making.  
It reflects real-world analytical thinking, data interpretation, and problem-solving using relational databases.

---

## 👨‍💻 Author
**Dipak Laghe**  
_Data Analyst | SQL • Excel • Tableau_  
📍 Pune, India  
🔗 [LinkedIn](https://www.linkedin.com/in/dipak-laghe-3b169a281/)  
🔗 [GitHub](https://github.com/Dipaklaghe0209)
