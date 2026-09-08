# 📊 UK Data Engineer Job Market — Pipeline & Analysis

A two-part SQL project: an **🔄 ETL pipeline** that builds a job-postings data warehouse, and a **📈 market analysis** layer that queries it to answer "what skills should a Data Engineer learn?"

Built with **🦆 DuckDB**, served on **🐐 MotherDuck**.

---

## 🧱 Part 1 — ETL Pipeline & Data Warehouse

Extracts raw job-posting CSVs from cloud storage, transforms them into a star schema, and loads purpose-built marts.

| Script | Purpose |
|---|---|
| `01_create_tables_dw.sql` | 🏛️ Star schema DDL (fact + dims) |
| `02_load_schema_dw.sql` | 📥 Load raw CSVs into the warehouse |
| `03_create_flat_mart.sql` | 📄 Denormalized analyst-friendly table |
| `04_create_skills_mart.sql` | 🧩 Monthly skill-demand fact table |
| `05_create_priority_mart.sql` | 🎯 Priority-roles snapshot |
| `06_update_priority_mart.sql` | 🔄 Incremental `MERGE` update |
| `build_dw_marts.sql` | ▶️ Full build, end-to-end |

**⭐ Schema:** `company_dim` + `skills_dim` → `job_postings_fact` ← `skills_job_dim` (bridge)

---

## 📈 Part 2 — SQL Job Market Analysis

Three queries against the warehouse, answering:

| # | Question | Script |
|---|---|---|
| 1️⃣ | 🔥 What skills are most **in demand**? | `01_Top_Demanded_Skills.sql` |
| 2️⃣ | 💰 What skills pay the **most**? | `02_Highest_Paying_Skill.sql` |
| 3️⃣ | ⚖️ What's the **optimal** skill (pay × demand)? | `03_Optimal_Skill.sql` |

### 🔑 Key Findings
- 🐍 **SQL & Python** dominate demand — the baseline for any Data Engineer role
- ☁️ **Azure, AWS, GCP** are both widely demanded *and* well paid
- 💎 **BigQuery, Terraform, Snowflake, Kubernetes** pay the most, but as niche add-ons
- 🏆 **Optimal pick: Azure** — best balance of high pay and broad demand, followed by SQL, Snowflake, GCP, AWS
- ⚠️ **Power BI & PySpark** — decent demand but the weakest pay in the set

---

## 🧠 Skills Demonstrated

`ETL/ELT` · `star schema & dimensional modelling` · `data marts` · `idempotent DDL` · `incremental MERGE / upsert` · `window & aggregate functions` (`MEDIAN`, `LN`, `GROUP BY ALL`) · `data validation` · `cloud data warehousing`

---

## 🛠️ Tech Stack
🦆 DuckDB · 🐐 MotherDuck · ☁️ Google Cloud Storage · 🖥️ VS Code · 🔀 Git & GitHub