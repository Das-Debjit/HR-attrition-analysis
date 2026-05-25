# 👥 HR Attrition Analysis Dashboard
### People Analytics | IBM HR Dataset | 1,470 Employees

<img width="1288" height="726" alt="hr_attrition_dashboard_preview" src="https://github.com/user-attachments/assets/3bd5b875-3483-4e99-b8c0-dbd562ebe7ac" />


---

## 📌 Business Problem

The HR team at a large organization needed to understand:
- Why are employees leaving and at what rate?
- Which departments and job roles are at highest risk?
- What factors — salary, overtime, age, satisfaction — are driving attrition?
- How can the company build a data-driven retention strategy?

The goal was to deliver actionable insights enabling HR to proactively intervene before losing critical talent.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python (Pandas, Matplotlib, Seaborn) | Data cleaning, EDA, feature engineering |
| SQL (SQLite) | Business queries & attrition analysis |
| Power BI Desktop | Interactive HR dashboard |
| Google Colab | Analysis environment |
| GitHub | Version control & project hosting |

---

## 📁 Project Structure

```
hr-attrition-analysis/
│
├── Data/
│   ├── hr_attrition.csv                  ← Raw dataset
│   └── hr_attrition_cleaned.csv          ← Cleaned & enriched dataset
│
├── Notebook/
│   └── hr_attrition_analysis.ipynb       ← Python EDA + SQL notebook
│
├── SQL/
│   └── hr_attrition_analysis.sql         ← 10 business SQL queries
│
├── Dashboard/
│   ├── hr_attrition_dashboard.pbix       ← Power BI dashboard file
│   └── dashboard_preview.png             ← Dashboard screenshot
│
└── README.md
```

---

## 📊 Dataset Overview

- **Source:** IBM HR Analytics Employee Attrition Dataset (Kaggle)
- **Records:** 1,470 employees
- **Features:** 35 columns including Age, Department, JobRole, MonthlyIncome, OverTime, JobSatisfaction
- **Target:** Attrition (Yes/No)

---

## 🔍 Key Findings & Business Insights

### 1. 📊 Overall Attrition
| Metric | Value |
|---|---|
| Total Employees | 1,470 |
| Employees Left | 237 |
| **Overall Attrition Rate** | **16.12%** |
| Avg Monthly Income (Stayed) | $6,832 |
| Avg Monthly Income (Left) | $4,787 |

> **Insight:** Employees who left earned 30% less on average than those who stayed — salary is a primary driver.

---

### 2. 🏢 Department Risk
| Department | Attrition Rate |
|---|---|
| Sales | 20.63% 🔴 |
| Human Resources | 19.05% 🔴 |
| Research & Development | 13.84% ✅ |

> **Insight:** Sales department has the highest attrition — nearly 1 in 5 employees leaving annually.

---

### 3. 💼 Job Role Risk
| Job Role | Attrition Rate |
|---|---|
| Sales Representative | 39.76% 🔴 |
| Laboratory Technician | 23.94% 🔴 |
| Human Resources | 23.08% 🔴 |
| Sales Executive | 17.48% ⚠️ |
| Research Scientist | 16.10% ⚠️ |

> **Insight:** Sales Representatives have a crisis-level attrition rate of nearly 40% — almost 1 in 2 leaving.

---

### 4. ⏰ Overtime Impact
| Overtime | Attrition Rate |
|---|---|
| Yes | 30.53% 🔴 |
| No | 10.44% ✅ |

> **Insight:** Employees working overtime are 3x more likely to leave. Most critical combination: Sales Rep + Overtime = **66.67% attrition rate.**

---

### 5. 👶 Age Group Analysis
| Age Group | Attrition Rate |
|---|---|
| 18-25 | 34.78% 🔴 |
| 26-35 | 19.14% ⚠️ |
| 36-45 | 9.19% ✅ |
| 46-55 | 11.50% ✅ |
| 56-65 | 17.02% ⚠️ |

> **Insight:** Young employees (18-25) are leaving at more than double the company average — early career retention is critical.

---

### 6. 😊 Job Satisfaction Impact
| Satisfaction | Attrition Rate |
|---|---|
| Low | 22.84% 🔴 |
| Medium | 16.43% ⚠️ |
| High | 16.52% ⚠️ |
| Very High | 11.33% ✅ |

> **Insight:** Clear inverse relationship — higher satisfaction = lower attrition. Improving satisfaction from Low to Very High could halve attrition risk.

---

### 7. 📅 Tenure Insights
| Metric | Left | Stayed |
|---|---|---|
| Avg Years at Company | 5.13 | 7.37 |
| Avg Total Experience | 8.24 | 11.86 |
| Avg Years Since Promotion | 1.95 | 2.23 |

> **Insight:** Employees leave earlier in their tenure — first 2 years are the highest risk window.

---

## 💡 Business Recommendations

1. **Implement overtime policy** — cap mandatory overtime, especially in Sales and R&D. Could reduce attrition from 30.53% to near 10%.
2. **Salary review for Sales Representatives** — avg income of $2,513 for a role with 39.76% attrition is unsustainable.
3. **Early career retention program** — mentorship and structured growth paths for 18-25 age group.
4. **Job satisfaction surveys** — quarterly pulse checks with action plans for Low satisfaction employees.
5. **Promotion velocity** — employees with longer time since last promotion show higher attrition risk; create clearer promotion timelines.
6. **Sales department intervention** — dedicated HR business partner for Sales given 20.63% department attrition.

---

## 🗄️ SQL Highlights

10 business queries written in SQLite covering:
- Overall and segmented attrition rates
- High risk employee profiling
- Salary gap analysis
- Combined risk factors (Department + Overtime)

See full queries in [`SQL/hr_attrition_analysis.sql`](SQL/hr_attrition_analysis.sql)

---

## 📂 How to Use

1. Clone this repository
2. Open `Notebook/hr_attrition_analysis.ipynb` in Google Colab or Jupyter
3. Open `Dashboard/hr_attrition_dashboard.pbix` in Power BI Desktop
4. Use Department, OverTime, and AgeGroup slicers to explore insights

---

## 👤 Author

**Debjit Das**
- 📧 debjitdas1409@gmail.com
- 💼 [LinkedIn](https://linkedin.com/in/debjitdas82)
- 🐙 [GitHub](https://github.com/Das-Debjit)
