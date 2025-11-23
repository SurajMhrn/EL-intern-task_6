# 🛒 Online Retail Data Analysis

## 📌 Project Overview

This project performs a complete analysis of **Online Retail transactional data** to extract meaningful business insights such as **monthly revenue**, **order volume**, **Average Order Value (AOV)**, **customer segmentation**, and **product-level performance**. The dataset spans a **13‑month period** from **December 2010 to December 2011**.

The goal is to help stakeholders understand sales patterns, customer behavior, and geographic performance using SQL-based analytics.

---

## 📊 Data Source

The analysis uses the file: **`online_retail.csv`**

### **Key Columns**

| Column Name     | Description                                              |
| --------------- | -------------------------------------------------------- |
| **InvoiceNo**   | Unique invoice ID (starts with `C` for cancelled orders) |
| **Quantity**    | Number of units purchased per product per invoice        |
| **InvoiceDate** | Timestamp of the transaction                             |
| **UnitPrice**   | Price per unit in £                                      |
| **CustomerID**  | Identifier for each customer                             |
| **Country**     | Customer's country of residence                          |

---

## 🛠️ Tools & Technology

| Category      | Tool            | Purpose                                |
| ------------- | --------------- | -------------------------------------- |
| **Database**  | SQLite          | Query execution & storage              |
| **Language**  | SQL             | Main language for analysis             |
| **Scripting** | Python + Pandas | ETL, especially InvoiceDate formatting |

### Important Note

Before loading data into SQLite, ensure the **InvoiceDate is converted** into the format:

```
YYYY-MM-DD HH:MM:SS
```

This ensures functions like `STRFTIME` work correctly.

---

## ⚙️ SQL Analysis Scripts

All SQL scripts are located in the `/sql` directory.

---

## 1️⃣ Monthly Analysis — `monthly_analysis.sql`

This script focuses on computing time-series business metrics.

### **Metrics Calculated**

* **Monthly Revenue** → `SUM(Quantity * UnitPrice)`
* **Monthly Order Volume** → `COUNT(DISTINCT InvoiceNo)`

These metrics help track business growth and seasonality trends.

---

## 2️⃣ Deeper Insights — `deeper_analysis.sql`

This script includes **9 advanced SQL queries** for in‑depth business intelligence.

### **Key Insights Covered**

* **Top 5 Customers by Total Spend** (High‑Value Customers)
* **Overall AOV (Average Order Value)**
* **Revenue by Country**
* **Total Cancelled Orders** (`InvoiceNo LIKE 'C%'`)
* **Month with Highest AOV**
* **Net Revenue** (excluding cancelled orders)
* **Product Popularity and Customer Segmentation**

These help understand spending behavior, geographical demand, and operational inefficiencies.

---

## 🚀 How to Run the Analysis

### **1. Set Up a SQL Database**

Use any SQL environment:

* SQLite (recommended)
* MySQL
* PostgreSQL

### **2. Load the Dataset**

Import `online_retail.csv` into a table named:

```
retail_data
```

Ensure InvoiceDate is converted to SQL-compatible datetime.

### **3. Run the SQL Scripts**

Execute in this order:

1. `monthly_analysis.sql`
2. `deeper_analysis.sql`

This will generate all metrics, including revenue, AOV, customer rankings, and cancellation trends.

---

## 📁 Project Structure

```
📦 online-retail-analysis
├── sql/
│   ├── monthly_analysis.sql
│   └── deeper_analysis.sql
├── data/
│   └── online_retail.csv
└── README.md
```

---

## 📬 Contact

For queries or improvements, feel free to reach out.

---

🎉 **Analysis completed successfully — providing a full data-driven view of Online Retail performance!**
